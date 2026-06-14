class BooksController < ApplicationController
  before_action :set_book, only: %i[show edit update destroy]

  # Sort options for the library, in menu order.
  SORTS = {
    "title" => { label: "Title (A–Z)", order: { title: :asc } },
    "author" => { label: "Author (A–Z)", order: { author: :asc } },
    "year" => { label: "Year (newest)", order: { year: :desc } },
    "recent" => { label: "Recently added", order: { created_at: :desc } }
  }.freeze

  # GET / and /books — "My Library"
  def index
    @sort = SORTS.key?(params[:sort]) ? params[:sort] : "title"
    @status = params[:status].presence_in(Book.statuses.keys)

    books = Book.order(SORTS[@sort][:order])
    books = books.where(status: @status) if @status

    @has_books = Book.exists?
    @books_by_status = books.group_by(&:status)
    # Sections to render, in order, honoring the status filter.
    @sections = Book::STATUS_ORDER.select { |s| @status.nil? || @status == s }
  end

  def show
  end

  def new
    @book = Book.new
  end

  def edit
  end

  def create
    @book = Book.new(book_params)
    if @book.save
      attach_cover_from_hardcover
      redirect_to @book, notice: "Book added to your library."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @book.update(book_params)
      redirect_to @book, notice: "Book updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @book.destroy
    redirect_to books_path, notice: "Book removed from your library."
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:title, :author, :year, :genres, :themes, :description, :status, :cover)
  end

  # When the form was prefilled from Hardcover and the user didn't upload their
  # own file, download the Hardcover cover and attach it. Best-effort: a failure
  # here never blocks book creation.
  def attach_cover_from_hardcover
    return if @book.cover.attached?

    url = params.dig(:book, :cover_url)
    cover = Hardcover.download_cover(url)
    return unless cover

    @book.cover.attach(io: cover[:io], filename: cover[:filename], content_type: cover[:content_type])
  end
end
