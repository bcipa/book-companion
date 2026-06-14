class NotesController < ApplicationController
  before_action :set_notable, only: :create

  def create
    @note = @notable.notes.build(note_params)
    if @note.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_back fallback_location: redirect_target_for(@notable), notice: "Note added." }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace(helpers.dom_id(@notable, :new_note), partial: "notes/form", locals: { notable: @notable }) }
        format.html { redirect_back fallback_location: redirect_target_for(@notable), alert: @note.errors.full_messages.to_sentence }
      end
    end
  end

  def destroy
    @note = Note.find(params[:id])
    notable = @note.notable
    @note.destroy
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_back fallback_location: redirect_target_for(notable), notice: "Note deleted." }
    end
  end

  private

  # Resolve the polymorphic parent from params, restricted to an allowlist so a
  # request can't attach notes to arbitrary models.
  def set_notable
    type = params[:notable_type].to_s
    raise ActiveRecord::RecordNotFound unless Note::NOTABLE_TYPES.include?(type)

    @notable = type.constantize.find(params[:notable_id])
  end

  def note_params
    params.require(:note).permit(:body)
  end

  # Notes on a chapter-character appearance live on the chapter page.
  def redirect_target_for(notable)
    notable.is_a?(ChapterCharacter) ? notable.chapter : notable
  end
end
