class TransactionsController < ApplicationController
  before_action :set_event, only: [:new, :create]

  def new
    @transaction = Transaction.new
  end

  
  def create
    @transaction = Transaction.new(transaction_params)
    @transaction.attendee = current_user
    @transaction.event = @event
    @transaction.number_of_tickets = @transaction.number_of_tickets.to_i # Convert to integer here
    @transaction.total_price = @event.ticket_price * @transaction.number_of_tickets
  
    respond_to do |format|
      if @event.seats_left >= @transaction.number_of_tickets && @transaction.save
        update_event_seats_left(@transaction.number_of_tickets)

        format.html { redirect_to confirmation_event_tickets_path, notice: 'Transaction completed successfully!' }
        format.turbo_stream do
          flash.now[:notice] = 'Transaction completed successfully!'
          render turbo_stream: turbo_stream.update('flash', partial: 'layouts/flash', locals: { flash: flash.to_hash })
        end
      else
        flash.now[:alert] = @event.seats_left < @transaction.number_of_tickets.to_i ? 'Sorry, the event is fully booked.' : 'Unable to process the transaction.'

        format.html { render :new, status: :unprocessable_entity }
        format.turbo_stream do
          render turbo_stream: turbo_stream.update('flash', partial: 'layouts/flash', locals: { flash: flash }), status: :unprocessable_entity
        end
      end
    end
  end
  
  

  private

  def set_event
    @event = Event.find(params[:event_id])
  rescue ActiveRecord::RecordNotFound
    redirect_to events_path, alert: 'Event not found.'
  end

  def transaction_params
    params.require(:transaction).permit(:number_of_tickets)
  end


  def calculate_total_price(price_per_ticket, number_of_tickets)
    price_per_ticket * number_of_tickets
  end

  def update_event_seats_left(number_of_tickets)
    @event.seats_left -= number_of_tickets
    @event.save
  end
end
