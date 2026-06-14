class CharacterRelationshipsController < ApplicationController
  before_action :set_character, only: :create
  before_action :set_relationship, only: %i[update destroy]

  def create
    @relationship = @character.character_relationships.build(relationship_params)
    if @relationship.save
      redirect_to @character, notice: "Relationship added."
    else
      redirect_to @character, alert: @relationship.errors.full_messages.to_sentence
    end
  end

  def update
    if @relationship.update(relationship_params)
      redirect_back fallback_location: @relationship.character, notice: "Relationship note saved."
    else
      redirect_back fallback_location: @relationship.character, alert: @relationship.errors.full_messages.to_sentence
    end
  end

  def destroy
    character = @relationship.character
    @relationship.destroy
    redirect_to character, notice: "Relationship removed."
  end

  private

  def set_character
    @character = Character.find(params[:character_id])
  end

  def set_relationship
    @relationship = CharacterRelationship.find(params[:id])
  end

  def relationship_params
    params.require(:character_relationship).permit(:related_character_id, :kind, :description)
  end
end
