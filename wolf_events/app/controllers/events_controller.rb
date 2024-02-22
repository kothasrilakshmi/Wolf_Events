class EventsController < ApplicationController
  before_action :set_event, only: %i[ show edit update destroy ]
  

  # GET /events or /events.json
  def index
    @events = Event.all
    @events = @events.where(name: params[:event_name]) if params[:event_name].present?
    @events = @events.where(category: params[:category]) if params[:category].present?
    @events = @events.where(date: params[:date]) if params[:date].present?
    @events = @events.where('ticket_price <= ?', params[:max_price]) if params[:max_price].present?
    @valid_events = Event.all
    @valid_events = @valid_events.where(name: params[:event_name]) if params[:event_name].present?
    @valid_events = @valid_events.where(category: params[:category]) if params[:category].present?
    @valid_events = @valid_events.where(date: params[:date]) if params[:date].present?
    @valid_events = @valid_events.where('ticket_price <= ?', params[:max_price]) if params[:max_price].present?
    @valid_events = @valid_events.all.select { |event| 
    event.is_valid_event?(event.date,event.end_time,event.seats_left) }
  end

  # GET /events/1 or /events/1.json
  def show
  end

  # GET /events/new
    def new
      @event = Event.new
      if params[:room_id].present?
        @date = DateTime.parse(params[:date])
        @start_time = DateTime.parse(params[:start_time])
        @end_time = DateTime.parse(params[:end_time])
        @room = Room.find_by(id: params[:room_id])
        @location = @room.location if @room
      end
    end


  # GET /events/1/edit
  def edit
    @room = @event.room
    if params[:room_id].present?
      @room = Room.find_by(id: params[:room_id])
      @location = @room.location if @room
    end
  end

  # POST /events or /events.json
  def create
    @event = Event.new(event_params)
    if params[:event][:room_id].present?
      @room = Room.find_by(id: params[:event][:room_id])
      if @room.nil?
        flash[:alert] = "Room not found. Please select a valid room."
        return redirect_to new_event_path
      end
    end
    respond_to do |format|
      if @event.save
        # If the event is successfully saved, it means it passed all validations including room availability
        format.html { redirect_to event_url(@event), notice: "Event was successfully created." }
        format.json { render :show, status: :created, location: @event }
      else
        # If saving the event fails, it will automatically include any custom validation errors you've added
        # This includes the room availability check if you've implemented it in the Event model
        format.html { render :new, status: :unprocessable_entity, locals: { rooms: @rooms } }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /events/1 or /events/1.json
  def update
    respond_to do |format|
      if @event.update(event_params)
        format.html { redirect_to event_url(@event), notice: "Event was successfully updated." }
        format.json { render :show, status: :ok, location: @event }
      else
        @rooms = Room.all
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  def book_ticket
    @event = Event.find(params[:id])
    number_of_tickets = params[:number_of_tickets].to_i
  
    if @event.seats_left >= number_of_tickets
      # Create an EventTicket for the current user and the event
      EventTicket.create!(attendee: current_user, event: @event, number_of_tickets: number_of_tickets)
  
      # Update the number of seats left
      @event.update!(seats_left: @event.seats_left - number_of_tickets)
      redirect_to confirmation_event_tickets_path, notice: "Tickets booked successfully!"
    else
      redirect_to @event, alert: "Not enough seats available."
    end
  end
  

  # DELETE /events/1 or /events/1.json
  def destroy
    @event.event_tickets.destroy_all
    @event.reviews.destroy_all
    @event.destroy!

    respond_to do |format|
      format.html { redirect_to events_url, notice: "Event was successfully destroyed." }
      format.json { head :no_content }
    end

    rescue ActiveRecord::InvalidForeignKey => e
      # Handle the case where the event cannot be deleted due to foreign key constraints
      respond_to do |format|
        format.html { redirect_to @event, alert: 'Event cannot be deleted because it has associated records.' }
        format.json { render json: { error: e.message }, status: :unprocessable_entity }
      end
  end

  def my_tickets
    @attendee = current_user
    @tickets = @attendee.event_tickets.includes(:event) # Eager-load events to reduce database queries
  end

  def cancel_ticket
    ticket = current_user.event_tickets.find_by(id: params[:id])
    if ticket && ticket.event.date > Date.today
      ticket.destroy
      redirect_to my_tickets_path, notice: "Ticket was successfully canceled."
    else
      redirect_to my_tickets_path, alert: "Ticket cannot be canceled."
    end
  end
  #end of dee code

  
    
  def confirmation
    @ticket = EventTicket.find(params[:ticket_id])
    @total_price = params[:total_price].to_f

    unless @ticket && @ticket.attendee == current_user
      redirect_to events_path, alert: 'No recent ticket booking found.'
    end
  end


    def generate_confirmation_number
      loop do
        confirmation_number = SecureRandom.hex(6)
        return confirmation_number unless EventTicket.exists?(confirmation_number: confirmation_number)
      end
    end

    private
    # Use callbacks to share common setup or constraints between actions.
    def set_event
      @event = Event.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def event_params
      params.require(:event).permit(:name, :room_id, :category, :date, :start_time, :end_time, :ticket_price, :seats_left)
    end
end
