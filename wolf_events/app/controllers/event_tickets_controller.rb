require 'securerandom'


class EventTicketsController < ApplicationController
  before_action :set_event_ticket, only: [:show, :edit, :update, :destroy, :cancel]
  before_action :set_event, only: [:new, :create]
  before_action :check_admin, only: [:edit, :update, :destroy]
  before_action :check_ticket_owner, only: [:cancel]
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
    @event_ticket = EventTicket.new
  end

  # GET /event_tickets/1/edit
  def edit
  end

  # POST /event_tickets
  def create
    @event_ticket = EventTicket.new(event_ticket_params.merge(event: @event, attendee: current_user))
    # Generate a unique confirmation number
    @event_ticket.confirmation_number = generate_confirmation_number
  
    if @event_ticket.save
      @event.seats_left -= @event_ticket.number_of_tickets
      @event.save
      # Redirect to the confirmation page with the ID of the newly created ticket
      redirect_to confirmation_event_ticket_path(@event_ticket), notice: "Event ticket was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def update
    # Generate a new unique confirmation number
    @event_ticket.confirmation_number = generate_confirmation_number
  
    if @event_ticket.update(event_ticket_params)
      redirect_to @event_ticket, notice: 'Event ticket was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  
  
  # DELETE /event_tickets/1
  def destroy
    @event_ticket.destroy
    redirect_to event_tickets_url, notice: 'Event ticket was successfully destroyed.'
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

  private

  def set_event_ticket
    @event_ticket = EventTicket.find_by(id: params[:id])
    unless @event_ticket
      redirect_to events_path, alert: "Ticket not found."
    end
  end

  def generate_confirmation_number
    loop do
      random_number = SecureRandom.hex(10) # This generates a random hex string.
      break random_number unless EventTicket.exists?(confirmation_number: random_number)
    end
  end

    def set_event
      @event = Event.find(params[:event_id])
    end

    def event_ticket_params
      params.require(:event_ticket).permit(:number_of_tickets, :attendee_id, :event_id)
    end

    def check_admin
      redirect_to(root_url, alert: "You're not authorized to perform this action.") unless current_user.admin?
    end

    def check_ticket_owner
      redirect_to(root_url, alert: "You're not authorized to perform this action.") unless current_user == @event_ticket.attendee || current_user.admin?
    end
end
