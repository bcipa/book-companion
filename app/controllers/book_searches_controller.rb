class BookSearchesController < ApplicationController
  # GET /books/search?q=… — Hardcover search results, rendered into a Turbo Frame
  # on the new-book page.
  def index
    @query = params[:q].to_s.strip
    @results = @query.present? ? Hardcover.search_books(@query) : []
  rescue Hardcover::Error => e
    @error = e.message
    @results = []
  end
end
