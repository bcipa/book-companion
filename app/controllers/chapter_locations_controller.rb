class ChapterLocationsController < ApplicationController
  before_action :set_chapter, only: :create

  # Link an existing book location to this chapter.
  def create
    location = @chapter.book.locations.find(params.require(:chapter_location).permit(:location_id)[:location_id])
    ChapterLocation.find_or_create_by(chapter: @chapter, location: location)
    redirect_to @chapter, notice: "Location added to chapter."
  end

  def destroy
    chapter_location = ChapterLocation.find(params[:id])
    chapter = chapter_location.chapter
    chapter_location.destroy
    redirect_to chapter, notice: "Location removed from chapter."
  end

  private

  def set_chapter
    @chapter = Chapter.find(params[:chapter_id])
  end
end
