class RoomsController < ApplicationController
  before_action :set_room, only: %i[ show edit update destroy ]

  # GET /rooms or /rooms.json
  def index
    @rooms = Room.all
  end

  # GET /rooms/1 or /rooms/1.json
  def show
  end

  # GET /rooms/new
  def new
    @room = Room.new
  end

  # GET /rooms/1/edit
  def edit
  end

  # POST /rooms or /rooms.json
  def create
    @room = Room.new(room_params)

    respond_to do |format|
      if @room.save
        format.html { redirect_to room_url(@room), notice: "Room was successfully created." }
        format.json { render :show, status: :created, location: @room }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @room.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /rooms/1 or /rooms/1.json
  def update
    respond_to do |format|
      if @room.update(room_params)
        format.html { redirect_to room_url(@room), notice: "Room was successfully updated." }
        format.json { render :show, status: :ok, location: @room }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @room.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /rooms/1 or /rooms/1.json
  def destroy
    @room.destroy!

    respond_to do |format|
      format.html { redirect_to rooms_url, notice: "Room was successfully destroyed." }
      format.json { head :no_content }
    end
  end

 

    def search
      # This action will just render the search form
    end
  
    def available
      @extra = params[:extra] if params[:extra].present?
      @date = DateTime.parse(params[:available_date]).to_date if params[:available_date].present?
      @start_time = DateTime.parse(params[:available_start_time]).strftime("%H:%M:%S") if params[:available_start_time].present?
      @end_time = DateTime.parse(params[:available_end_time]).strftime("%H:%M:%S") if params[:available_end_time].present?
      @start_time = DateTime.parse(@date.to_s+" "+@start_time.to_s) if params[:available_start_time].present?
      @end_time = DateTime.parse(@date.to_s+" "+@end_time.to_s) if params[:available_end_time].present?
      if params[:available_date].blank? || params[:available_start_time].blank? || params[:available_end_time].blank? || @extra.nil?
        flash.now[:alert] = "Cant be nill"
        respond_to do |format|
          format.html { redirect_to new_event_path,notice: "All date and time fields must be filled."}
          format.turbo_stream { render turbo_stream: turbo_stream.update("flash_messages", partial: "flash_messages") }
        end
        return
      end
      
      if @end_time <= @start_time
        flash.now[:alert] = "End time must be after start time."
        respond_to do |format|
          format.html { redirect_to new_event_path,notice: "End time must be after start time."}
          format.turbo_stream { render turbo_stream: turbo_stream.update("flash_messages", partial: "flash_messages") }
        end
        return
      end
      @available_rooms = Room.all.select { |room| puts(room.location) 
      room.is_available?(@date,@start_time, @end_time) }
      puts(@available_rooms)
      if @extra != "new_record"
        @event = Event.find(@extra) 
        @event.date = DateTime.parse(@date.to_s)
        @event.start_time = DateTime.parse(@start_time.to_s)
        @event.end_time = DateTime.parse(@end_time.to_s)
        if @event.save
          # If the event saves successfully
          flash[:notice] = 'Event times updated successfully.'
        else
          # If the event does not save successfully
          flash[:alert] = 'Could not update event times.'
        end
      end
    end
  

    def select_room
      @room_id = params[:room_id]
      # Redirect to the new event page with the selected room_id
      redirect_to new_event_path(room_id: @room_id)
    end

    # Only allow a list of trusted parameters through.
    private
    # Use callbacks to share common setup or constraints between actions.
    def set_room
      @room = Room.find(params[:id])
    end
    
    def available_room_params
      params.require(:room).permit(:start_time, :end_time)
    end

    def room_params
      params.require(:room).permit(:location, :capacity)
    end
end
