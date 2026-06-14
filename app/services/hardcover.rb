# Thin client for the Hardcover GraphQL API (https://hardcover.app).
# Used to search books and pull cover art when adding a book.
#
# Auth: set HARDCOVER_API_TOKEN (or credentials hardcover.api_token) to the token
# from https://hardcover.app/account/api. Server-side only — Hardcover does not
# allow these queries to run in the browser.
require "net/http"
require "json"
require "uri"
require "stringio"

module Hardcover
  ENDPOINT = "https://api.hardcover.app/v1/graphql".freeze
  USER_AGENT = "BookCompanion (reading companion app)".freeze
  MAX_COVER_BYTES = 10 * 1024 * 1024

  SEARCH_QUERY = <<~GRAPHQL.freeze
    query SearchBooks($query: String!, $perPage: Int!) {
      search(query: $query, query_type: "Book", per_page: $perPage, page: 1) {
        results
      }
    }
  GRAPHQL

  class Error < StandardError; end

  module_function

  def configured?
    token.present?
  end

  def token
    ENV["HARDCOVER_API_TOKEN"].presence ||
      Rails.application.credentials.dig(:hardcover, :api_token)
  end

  # Returns an array of normalized result hashes (see #normalize).
  def search_books(query, limit: 8)
    query = query.to_s.strip
    return [] if query.blank?
    raise Error, "Hardcover isn't connected. Set HARDCOVER_API_TOKEN." if token.blank?

    data = post(SEARCH_QUERY, query: query, perPage: limit)
    hits_from(data).map { |hit| normalize(hit["document"] || {}) }.reject { |b| b[:title].blank? }
  end

  # Downloads a cover image and returns attachment params, or nil on any problem
  # (cover art is optional — never let it break book creation).
  def download_cover(url)
    url = url.to_s.strip
    return nil if url.blank?

    response = fetch_image(url)
    return nil unless response

    body = response.body
    content_type = response["content-type"].to_s
    return nil if body.blank? || body.bytesize > MAX_COVER_BYTES
    return nil unless content_type.start_with?("image/")

    { io: StringIO.new(body), filename: cover_filename(url, content_type), content_type: content_type }
  rescue StandardError
    nil
  end

  # --- internals ---

  def post(query, variables)
    uri = URI(ENDPOINT)
    request = Net::HTTP::Post.new(uri)
    request["Content-Type"] = "application/json"
    request["Authorization"] = auth_header
    request["User-Agent"] = USER_AGENT
    request.body = { query: query, variables: variables }.to_json

    response = http(uri).request(request)
    unless response.is_a?(Net::HTTPSuccess)
      raise Error, "Hardcover request failed (HTTP #{response.code})."
    end

    body = JSON.parse(response.body)
    if body["errors"].present?
      raise Error, Array(body["errors"]).map { |e| e["message"] }.join("; ")
    end

    body["data"] || {}
  rescue Net::OpenTimeout, Net::ReadTimeout, SocketError, JSON::ParserError => e
    raise Error, "Couldn't reach Hardcover (#{e.class})."
  end

  def auth_header
    value = token.to_s
    value.start_with?("Bearer ") ? value : "Bearer #{value}"
  end

  # `results` is the raw Typesense response; tolerate either a parsed object or a
  # JSON string, and a missing/odd shape.
  def hits_from(data)
    results = data.dig("search", "results")
    results = JSON.parse(results) if results.is_a?(String)
    results.is_a?(Hash) ? Array(results["hits"]) : []
  rescue JSON::ParserError
    []
  end

  def normalize(doc)
    {
      title: doc["title"],
      author: Array(doc["author_names"]).join(", "),
      year: doc["release_year"],
      genres: Array(doc["genres"]).first(5).join(", "),
      themes: Array(doc["moods"]).first(5).join(", "),
      description: doc["description"],
      cover_url: cover_url_from(doc),
      slug: doc["slug"]
    }
  end

  def cover_url_from(doc)
    image = doc["image"] || doc["cached_image"]
    case image
    when Hash then image["url"]
    when String then image
    end
  end

  def http(uri)
    Net::HTTP.new(uri.host, uri.port).tap do |h|
      h.use_ssl = true
      h.open_timeout = 5
      h.read_timeout = 15
    end
  end

  # HTTPS-only GET with a small redirect budget (cover CDNs often 30x).
  def fetch_image(url, redirects_left = 3)
    uri = URI.parse(url)
    return nil unless uri.is_a?(URI::HTTPS)

    request = Net::HTTP::Get.new(uri)
    request["User-Agent"] = USER_AGENT
    response = http(uri).request(request)

    case response
    when Net::HTTPSuccess
      response
    when Net::HTTPRedirection
      return nil if redirects_left.zero?
      fetch_image(response["location"], redirects_left - 1)
    end
  end

  def cover_filename(url, content_type)
    base = File.basename(URI.parse(url).path).presence || "cover"
    base = base.split("?").first
    return base if File.extname(base).present?

    ext = content_type.split("/").last.split("+").first
    "#{base}.#{ext}"
  end
end
