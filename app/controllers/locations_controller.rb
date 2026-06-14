class LocationsController < ApplicationController
  before_action :set_book, only: %i[new create]
  before_action :set_location, only: %i[show edit update destroy]

  def show
    @note = Note.new
  end

  def new
    @location = @book.locations.build
  end

  def edit
  end

  # Creates a book-scoped location. If a chapter_id is supplied (the chapter
  # page's quick-add), the location is also linked to that chapter. Reuses an
  # existing location with the same name so the book's list stays tidy.
  def create
    @location = @book.locations.find_or_initialize_by(name: location_params[:name].to_s.strip)
    @location.assign_attributes(location_params.except(:name))

    if @location.name.present? && @location.save
      link_to_chapter
      redirect_back_target(notice: "Location saved.")
    else
      redirect_back fallback_location: @book, alert: (@location.errors.full_messages.to_sentence.presence || "Name can't be blank")
    end
  end

  def update
    if @location.update(location_params)
      redirect_to @location, notice: "Location updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    book = @location.book
    @location.destroy
    redirect_to book, notice: "Location deleted."
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def set_location
    @location = Location.find(params[:id])
  end

  def link_to_chapter
    return if params[:chapter_id].blank?

    chapter = @book.chapters.find(params[:chapter_id])
    ChapterLocation.find_or_create_by(chapter: chapter, location: @location)
  end

  def redirect_back_target(notice:)
    if params[:chapter_id].present?
      redirect_to @book.chapters.find(params[:chapter_id]), notice: notice
    else
      redirect_to @location, notice: notice
    end
  end

  def location_params
    params.require(:location).permit(:name, :description)
  end
end
