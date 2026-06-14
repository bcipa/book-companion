class ChaptersController < ApplicationController
  before_action :set_book, only: %i[new create]
  before_action :set_chapter, only: %i[show edit update destroy]

  def show
  end

  def new
    @chapter = @book.chapters.build
  end

  def edit
  end

  def create
    @chapter = @book.chapters.build(chapter_params)
    if @chapter.save
      redirect_to @chapter, notice: "Chapter added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @chapter.update(chapter_params)
      redirect_to @chapter, notice: "Chapter updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    book = @chapter.book
    @chapter.destroy
    redirect_to book, notice: "Chapter deleted."
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def set_chapter
    @chapter = Chapter.find(params[:id])
  end

  def chapter_params
    params.require(:chapter).permit(:number, :title, :description)
  end
end
