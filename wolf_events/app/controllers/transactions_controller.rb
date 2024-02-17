class TransactionsController < ApplicationController
  before_action :set_event, only: [:new, :create]

  def new
    @transaction = Transaction.new
  end

  
  def create
    @transaction = Transaction.new(transaction_params)
    @transaction.attendee = current_user
    @transaction.event = @event

    if @event.seats_left < @transaction.number_of_tickets
      flash.now[:alert] = 'Sorry, the event is fully booked.'
      render :new and return
    end

    @transaction.total_price = @event.ticket_price * @transaction.number_of_tickets

    if @transaction.save
      update_event_seats_left(@transaction.number_of_tickets)
      redirect_to confirmation_event_tickets_path, notice: 'Transaction completed successfully!'
    else
      flash.now[:alert] = 'Unable to process the transaction. ' + @transaction.errors.full_messages.to_sentence
      render :new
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
