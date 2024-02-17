class EventsController < ApplicationController
  before_action :set_event, only: %i[ show edit update destroy ]
  

  # GET /events or /events.json
  def index
    @events = Event.all
    @events = @events.where(name: params[:event_name]) if params[:event_name].present?
    @events = @events.where(category: params[:category]) if params[:category].present?
    @events = @events.where(date: params[:date]) if params[:date].present?
    @events = @events.where('ticket_price <= ?', params[:max_price]) if params[:max_price].present?
  end

  # GET /events/1 or /events/1.json
  def show
  end

  # GET /events/new
  def new
    @event = Event.new
    @rooms = Room.all
  end

  # GET /events/1/edit
  def edit
    @rooms = Room.all
  end

  # POST /events or /events.json
  def create
    @event = Event.new(event_params)
    @rooms = Room.all # This is good for populating room selection in the form
  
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

  def room_availability
    # Check for any existing events in the same room and on the same date that overlap with the new event's timing
    overlapping_events = Event.where(room_id: room_id, date: date)
                              .where.not(id: id) # Exclude self for existing records
                              .where('(start_time < ? AND end_time > ?) OR (start_time < ? AND end_time > ?)', end_time, start_time, start_time, end_time)
  
    if overlapping_events.exists?
      errors.add(:base, 'The room is already reserved for the selected time slot on this date.')
    end
  end
  
  # PATCH/PUT /events/1 or /events/1.json
  def update
    respond_to do |format|
      if @event.update(event_params)
        format.html { redirect_to event_url(@event), notice: "Event was successfully updated." }
        format.json { render :show, status: :ok, location: @event }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /events/1 or /events/1.json
  def destroy
    @event.destroy!

    respond_to do |format|
      format.html { redirect_to events_url, notice: "Event was successfully destroyed." }
      format.json { head :no_content }
    end
  end
  # added by deepika
  ##def book_ticket
    #@event = Event.find(params[:id])
  #  if @event.seats_left > 0
   #   @attendee = current_user # Assuming you have a current_user method for authentication
    #  @event_ticket = EventTicket.new(event: @event, attendee: @attendee, confirmation_number: generate_confirmation_number)
     # if @event_ticket.save
      #  flash[:success] = "Ticket booked successfully!"
       # redirect_to @event # Redirect to the event page or any other appropriate page
     # else
      #  flash[:error] = "Failed to book ticket. Please try again."
       # redirect_to @event # Redirect to the event page or any other appropriate page
     # end
    #else
     # flash[:alert] = 'Event is fully booked.'
      #redirect_to @event
    #end
  #end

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

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_event
      @event = Event.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def event_params
      params.require(:event).permit(:name, :room_id, :category, :date, :start_time, :end_time, :ticket_price, :seats_left)
    end

   
    
    def confirmation
      # Assuming current_attendee is a helper method that returns the currently logged-in attendee
      @last_ticket = current_user.event_tickets.where(event_id: params[:event_id]).order(created_at: :desc).first
      unless @last_ticket
        redirect_to events_path, alert: "No recent ticket booking found."
      end
    end


    def generate_confirmation_number
      loop do
        confirmation_number = SecureRandom.hex(6)
        return confirmation_number unless EventTicket.exists?(confirmation_number: confirmation_number)
      end
    end
end
