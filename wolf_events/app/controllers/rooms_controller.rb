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
      @date = DateTime.parse(params[:date]).to_date if params[:date].present?
      @start_time = DateTime.parse(params[:start_time]).strftime("%H:%M:%S") if params[:start_time].present?
      @end_time = DateTime.parse(params[:end_time]).strftime("%H:%M:%S") if params[:end_time].present?
      @start_time = DateTime.parse(@date.to_s+" "+@start_time.to_s) if params[:start_time].present?
      @end_time = DateTime.parse(@date.to_s+" "+@end_time.to_s) if params[:end_time].present?
      @available_rooms = Room.all.select { |room| room.is_available?(@start_time, @end_time) }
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
