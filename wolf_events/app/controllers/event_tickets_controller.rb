class EventTicketsController < ApplicationController
  before_action :set_event_ticket, only: %i[ show edit update destroy ]
  before_action :set_event, only: %i[ new create ]
  skip_before_action :set_event_ticket, only: [:confirmation]
  # GET /event_tickets or /event_tickets.json

  def index
    @event_tickets = EventTicket.all
  end

  # GET /event_tickets/1 or /event_tickets/1.json
  def show
    @event_ticket = EventTicket.find(params[:id])
  end

  

  # GET /event_tickets/new
  def new
    @event_ticket = EventTicket.new
    @event_ticket.attendee_id = current_user.id if current_user.present?
    @event_ticket.event = @event
  end

  # GET /event_tickets/1/edit
  def edit
    @event_ticket.attendee_id = current_user.id if current_user.id.present?
    @event_ticket.event_id = params[:event_id] if params[:event_id].present?
    @event_ticket.room_id = params[:room_id] if params[:room_id].present?
  end

  # POST /event_tickets or /event_tickets.json
  def create
    @event_ticket = EventTicket.new(event_ticket_params.merge(event: @event))
    @event_ticket.attendee = current_user

    respond_to do |format|
      if @event_ticket.save
        # Reduce the number of seats left in the event
        @event.seats_left -= @event_ticket.number_of_tickets
        @event.save
        format.html { redirect_to confirmation_event_tickets_path, notice: "Event ticket was successfully created." }
        format.json { render :show, status: :created, location: @event_ticket }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @event_ticket.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /event_tickets/1 or /event_tickets/1.json
  def update
    respond_to do |format|
      if @event_ticket.update(event_ticket_params)
        format.html { redirect_to event_ticket_url(@event_ticket), notice: "Event ticket was successfully updated." }
        format.json { render :show, status: :ok, location: @event_ticket }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event_ticket.errors, status: :unprocessable_entity }
      end
    end
  end

  def confirmation
    @event_tickets = current_user.event_tickets.last
  end


  # DELETE /event_tickets/1 or /event_tickets/1.json
  def destroy
    @event_ticket.attendee_id = current_user.id if current_user.id.present?
    @event_ticket.event_id = params[:event_id] if params[:event_id].present?
    @event_ticket.room_id = params[:room_id] if params[:room_id].present?
  
    @event_ticket.destroy!

    respond_to do |format|
      format.html { redirect_to event_tickets_url, notice: "Event ticket was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_event_ticket
      @event_ticket = EventTicket.find(params[:id])
    end

    
    def set_event
      @event = Event.find_by(id: params[:event_id])
      unless @event
        redirect_to events_url, alert: "Event not found."
      end
    end

    # Only allow a list of trusted parameters through.
    def event_ticket_params
      params.require(:event_ticket).permit(:attendee_id, :event_id, :room_id, :confirmation_number, :number_of_tickets)
    end
end
