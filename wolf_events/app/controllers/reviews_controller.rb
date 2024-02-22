class ReviewsController < ApplicationController
  before_action :set_review, only: %i[show edit update destroy]
  before_action :authorized, only: [:new, :create, :edit, :update, :destroy]

  ALLOWED_CATEGORIES = ['Concerts', 'Sports', 'Arts & Theatre'].freeze

  # GET /reviews or /reviews.json
  def index
    if params[:my_reviews]
      # Fetches only the current user's reviews
      @reviews = current_user.reviews
      puts(@reviews)
    else
      
      # Fetches all reviews or filters them based on search parameters
      @reviews = Review.all
      if params[:attendee_email].present?
        @reviews = @reviews.joins(:attendee).where("LOWER(attendees.email) LIKE LOWER(?)", "%#{params[:attendee_email]}%")
      end
  
      if params[:event_name].present?
        @reviews = @reviews.joins(:event).where("LOWER(events.name) LIKE LOWER(?)", "%#{params[:event_name]}%")
      end
    end
  end

  # GET /reviews/1 or /reviews/1.json
  def show
  end

  # GET /reviews/new
  def new
    @review = Review.new
    #@review.attendee_id = current_user.id if current_user.id.present?
    @events = current_user.booked_events.where('date <= ? and end_time <?', Date.today,Time.now)
              .where(category: ALLOWED_CATEGORIES)
    # @events = Event.joins(:event_tickets)
    #            .where(event_tickets: { attendee_id: current_user.id })
    #            .where('events.date < ?', Date.today)

   
  end

  # GET /reviews/1/edit
  def edit
    @review = Review.find(params[:id])
    if current_user.id != @review.attendee_id
      redirect_to reviews_path, alert: "You can only edit your own reviews."
    else
      # Fetch events that are booked by the current user and have already been completed
      @events = current_user.booked_events.where('date < ?', Date.today)
    end
  end

  # POST /reviews or /reviews.json
  def create
    @review = Review.new(review_params)
    @review.attendee = current_user if current_user
  
    event = Event.find_by(id: @review.event_id)
    if ALLOWED_CATEGORIES.include?(event.category) && current_user.booked_events.include?(event) && event.date < Date.today
      if @review.save
        redirect_to event_url(@review.event), notice: "Review was successfully created."
      else
        @events = current_user.booked_events.where('date < ?', Date.today).where(category: ALLOWED_CATEGORIES)
        render :new, status: :unprocessable_entity
      end
    else
      flash.now[:alert] = "You can only review attended events in allowed categories."
      @events = current_user.booked_events.where('date < ?', Date.today).where(category: ALLOWED_CATEGORIES)
      render :new, status: :unprocessable_entity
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

  #my_reviews
def my_reviews
  @reviews = Review.where(attendee: current_user)
  render :index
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
