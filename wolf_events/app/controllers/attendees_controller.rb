class AttendeesController < ApplicationController
  skip_before_action :authorized, only: [:new, :create]
  before_action :set_attendee, only: %i[ show edit update destroy ]

  # GET /attendees or /attendees.json
  def index
    @attendees = Attendee.all
  end
  def booked_events
    Event.find_by_id(EventTicket.where("booked_for=?",current_user.id).event_id)
    Event
  end
  # GET /attendees/1 or /attendees/1.json
  def show
  end

  # GET /attendees/new
  def new
    @attendee = Attendee.new
  end

  # GET /attendees/1/edit
  def edit
  end

  # POST /attendees or /attendees.json
  def create
    @attendee = Attendee.new(attendee_params)

    respond_to do |format|
      if @attendee.save
        format.html { redirect_to attendee_url(@attendee), notice: "Attendee was successfully created." }
        format.json { render :show, status: :created, location: @attendee }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @attendee.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /attendees/1 or /attendees/1.json
  def update
    respond_to do |format|
      if @attendee.update(attendee_params)
        format.html { redirect_to attendee_url(@attendee), notice: "Attendee was successfully updated." }
        format.json { render :show, status: :ok, location: @attendee }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @attendee.errors, status: :unprocessable_entity }
      end
    end
  end

  def search_events_by_attendeename
    @event_name = params[:event_name] if params[:event_name].present?
    @event = Event.find_by(name: params[:event_name]) if params[:event_name].present?
  if @event
    @event_tickets =  EventTicket.where(event_id: @event.id)
    attendee_ids = @event_tickets.pluck(:booked_for)
    @attendees = Attendee.where(id: attendee_ids)

  end
  end

  # DELETE /attendees/1 or /attendees/1.json
  def destroy
    @attendee = Attendee.find(params[:id])
  
    # Prevent deletion if the attendee is an admin
    if @attendee.email == "admin@gmail.com"
      flash[:alert] = "Cannot destroy Admin."
      redirect_to @attendee and return
    end
  
    # Proceed to destroy the attendee
    EventTicket.where("booked_for =?",@attendee.id).destroy_all
    @attendee.destroy!
  
    # If the logged-in attendee is the one being destroyed, log them out
    if logged_in? && current_user == @attendee
      reset_session
      flash[:notice] = "Profile deleted and logged out."
      redirect_to root_url
    else
      # Respond to HTML and JSON formats accordingly
      respond_to do |format|
        format.html { redirect_to attendees_url, notice: "Attendee was successfully destroyed." }
        format.json { head :no_content }
      end
    end
  end
  
  private
    # Use callbacks to share common setup or constraints between actions.
    def set_attendee
      @attendee = Attendee.find_by(id: params[:id])
      redirect_to(attendees_url, alert: "Attendee not found.") if @attendee.nil?
    end

    # Only allow a list of trusted parameters through.
    def attendee_params
      params.require(:attendee).permit(:email, :password, :name, :phone, :address, :credit_card_info)
    end
end
