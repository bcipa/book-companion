class ChapterCharactersController < ApplicationController
  before_action :set_chapter, only: :create
  before_action :set_chapter_character, only: %i[update destroy]

  def create
    @chapter_character = @chapter.chapter_characters.build(chapter_character_params)
    if @chapter_character.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @chapter, notice: "Character added to chapter." }
      end
    else
      redirect_to @chapter, alert: @chapter_character.errors.full_messages.to_sentence
    end
  end

  def update
    if @chapter_character.update(chapter_character_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @chapter, notice: "Updated." }
      end
    else
      redirect_to @chapter, alert: @chapter_character.errors.full_messages.to_sentence
    end
  end

  def destroy
    @chapter_character.destroy
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @chapter, notice: "Character removed from chapter." }
    end
  end

  private

  def set_chapter
    @chapter = Chapter.find(params[:chapter_id])
  end

  def set_chapter_character
    @chapter_character = ChapterCharacter.find(params[:id])
    @chapter = @chapter_character.chapter
  end

  def chapter_character_params
    params.require(:chapter_character).permit(:character_id, :summary, :status)
  end
end
