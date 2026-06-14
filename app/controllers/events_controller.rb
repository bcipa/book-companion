class EventsController < ApplicationController
  EVENTABLE_TYPES = %w[Chapter].freeze

  before_action :set_eventable, only: :create
  before_action :set_event, only: %i[show edit update destroy move]

  def show
    @note = Note.new
  end

  def edit
  end

  def create
    @event = @eventable.events.build(event_params)
    if @event.save
      redirect_to @eventable, notice: "Event added to the timeline."
    else
      redirect_to @eventable, alert: @event.errors.full_messages.to_sentence
    end
  end

  def update
    if @event.update(event_params)
      redirect_to @event, notice: "Event updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    eventable = @event.eventable
    @event.destroy
    redirect_to eventable, notice: "Event deleted."
  end

  def move
    @event.move(params[:direction])
    redirect_to @event.eventable
  end

  private

  def set_eventable
    type = params[:eventable_type].to_s
    raise ActiveRecord::RecordNotFound unless EVENTABLE_TYPES.include?(type)

    @eventable = type.constantize.find(params[:eventable_id])
  end

  def set_event
    @event = Event.find(params[:id])
  end

  def event_params
    params.require(:event).permit(:title, :description, :location_id, character_ids: [])
  end
end
