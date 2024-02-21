class ReviewsController < ApplicationController
  before_action :set_review, only: %i[ show edit update destroy ]

  # GET /reviews or /reviews.json
  def index
    @reviews = Review.all

    
    if params[:attendee_email].present?
      # Assuming you have a name field in your attendee model
      @reviews = @reviews.joins(:attendee).where("LOWER(attendees.email) LIKE LOWER(?)", "%#{params[:attendee_email]}%")
    end

    if params[:event_name].present?
      # Assuming you have a name field in your event model
      @reviews = @reviews.joins(:event).where("LOWER(events.name) LIKE LOWER(?)", "%#{params[:event_name]}%")
    end
  end

  # GET /reviews/1 or /reviews/1.json
  def show
  end

  # GET /reviews/new
  def new
    @review = Review.new
    @review.attendee_id = current_user.id if current_user.id.present?
    @events = Event.joins(:event_tickets)
               .where(event_tickets: { attendee_id: current_user.id })
               #.where('events.date < ?', Date.today)

   
  end

  # GET /reviews/1/edit
  def edit
    @review.attendee_id = current_user.id if current_user.id.present?
  end

  # POST /reviews or /reviews.json
  def create
    @review = Review.new(review_params)
    #@event = Event.find_by(id: params[:event_id])
    @review.attendee = current_user if current_user
    respond_to do |format|
      if @review.save
        format.html { redirect_to event_url(@review.event), notice: "Review was successfully created." }
        format.json { render :show, status: :created, location: @review }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /reviews/1 or /reviews/1.json
  def update
    respond_to do |format|
      if @review.update(review_params)
        format.html { redirect_to review_url(@review), notice: "Review was successfully updated." }
        format.json { render :show, status: :ok, location: @review }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @review.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /reviews/1 or /reviews/1.json
  def destroy
    @review.attendee_id = current_user.id if current_user.id.present?
    @review.destroy!

    respond_to do |format|
      format.html { redirect_to reviews_url, notice: "Review was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_review
      @review = Review.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def review_params
      params.require(:review).permit(:attendee_id, :event_id, :rating, :feedback)
    end
end
