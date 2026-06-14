class CharactersController < ApplicationController
  before_action :set_book, only: %i[new create]
  before_action :set_character, only: %i[show edit update destroy]

  def show
    @note = Note.new
  end

  def new
    @character = @book.characters.build
  end

  def edit
  end

  def create
    @character = @book.characters.build(character_params)
    if @character.save
      redirect_to @character, notice: "Character added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @character.update(character_params)
      redirect_to @character, notice: "Character updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    book = @character.book
    @character.destroy
    redirect_to book, notice: "Character deleted."
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def set_character
    @character = Character.find(params[:id])
  end

  def character_params
    params.require(:character).permit(:name, :role, :description)
  end
end
