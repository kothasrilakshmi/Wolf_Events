require 'securerandom'


class EventTicketsController < ApplicationController
  before_action :set_event_ticket, only: [:show, :edit, :update, :destroy]
  before_action :set_event, only: [:new, :create]
  before_action :generate_confirmation_number, only: [:create, :update]


  # GET /event_tickets
  def index
    @event_tickets = EventTicket.all
  end

  # GET /event_tickets/1
  
  def show  
  end
  

  # GET /event_tickets/new
  def new
    @attendees = Attendee.all
    @event_ticket = EventTicket.new
  end

  def attendee_tickets
    @event_tickets = EventTicket.all.select { |ticket| ticket.attendee_id==current_user.id or ticket.booked_for==current_user.id }
  end

  # GET /event_tickets/1/edit
  def edit
    @attendees = Attendee.all
    @event_ticket = EventTicket.find(params[:id])
    @num_tickets = @event_ticket.number_of_tickets
    @event = Event.find_by(id: @event_ticket.event_id) if @event_ticket.event_id.present?

  end

  # POST /event_tickets
  def create
    @attendees = Attendee.all
    @event_ticket = EventTicket.new(event_ticket_params.merge(event: @event, attendee: current_user))
    # Generate a unique confirmation number
    @event_ticket.confirmation_number = generate_confirmation_number
  
    if @event_ticket.save
      @event.seats_left = @event.seats_left - @event_ticket.number_of_tickets
      @event.save
      # Redirect to the confirmation page with the ID of the newly created ticket
      redirect_to confirmation_event_ticket_path(@event_ticket), notice: "Event ticket was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def update
    @attendees = Attendee.all
    @event = Event.find_by(id: @event_ticket.event_id) if @event_ticket.event_id.present?
    @event_ticket.confirmation_number = generate_confirmation_number
    @old_number_of_tickets = @event_ticket.number_of_tickets.to_i
    @number_of_tickets = event_ticket_params[:number_of_tickets].to_i.to_i
    @updated_tickets = @number_of_tickets - @old_number_of_tickets
    if @event_ticket.update(event_ticket_params)
        @event.seats_left  = @event.seats_left - @updated_tickets
        @event.save
        if @event.save
          # If the event saves successfully
          puts "Event seats updated #{@old_number_of_tickets} #{@number_of_tickets} #{@updated_tickets}"
          flash[:notice] = 'Event seats updated'
        else
          # If the event does not save successfully
          flash[:alert] = 'Could not update event seats.'
        end
      redirect_to confirmation_event_ticket_path(@event_ticket), notice: 'Event ticket was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  
  
  # DELETE /event_tickets/1
  def destroy
    @event = @event_ticket.event
    @tickets_num = @event_ticket.number_of_tickets
    @event_ticket.destroy!
    @event.seats_left = @event.seats_left + @tickets_num
    if @event.save
      # If the event saves successfully
      flash[:notice] = 'Event seats updated'
    else
      # If the event does not save successfully
      flash[:alert] = 'Could not update event times.'
    end

    respond_to do |format|
      format.html { redirect_to event_tickets_url, notice: "Event ticket was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  # POST /event_tickets/1/cancel
  def cancel
    if @event_ticket.event.date > Date.today
      @event_ticket.destroy
      redirect_to my_tickets_path, notice: 'Ticket was successfully canceled.'
    else
      redirect_to my_tickets_path, alert: 'Past event tickets cannot be canceled.'
    end
  end

  def confirmation
    @last_ticket = EventTicket.find(params[:id])
    # You may want to add checks to ensure the correct user is accessing the ticket, etc.
  end

  def generate_confirmation_number
    loop do
      random_number = SecureRandom.hex(10) # This generates a random hex string.
      break random_number unless EventTicket.exists?(confirmation_number: random_number)
    end
  end
  private

  def set_event_ticket
    @event_ticket = EventTicket.find(params[:id]) 
  end

    def set_event
      @event = Event.find(params[:event_id])
    end

    def event_ticket_params
      params.require(:event_ticket).permit(:number_of_tickets, :attendee_id, :event_id,:booked_for)
    end
end
