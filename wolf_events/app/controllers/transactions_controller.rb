class TransactionsController < ApplicationController
  before_action :set_event, only: [:new, :create]

  def new
    @transaction = Transaction.new
  end

  def create
    @transaction = Transaction.new(transaction_params)
    @transaction.attendee = current_user
    @transaction.event = @event
    @transaction.total_price = calculate_total_price(@event.ticket_price, @transaction.number_of_tickets)

    if @event.seats_left < @transaction.number_of_tickets
      flash.now[:alert] = 'Sorry, the event is fully booked.'
      render :new and return
    end

    if @transaction.save
      update_event_seats_left(@transaction.number_of_tickets)

      # Create EventTicket here after saving the transaction
      @event_ticket = EventTicket.create(
        attendee: current_user,
        event: @event,
        transaction: @transaction,
        number_of_tickets: @transaction.number_of_tickets,
        confirmation_number: "DLT#{current_user.id}"
      )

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
