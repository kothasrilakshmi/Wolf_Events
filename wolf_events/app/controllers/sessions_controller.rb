class SessionsController < ApplicationController
  skip_before_action :authorized, only: [:new, :create]

  def new
  end

  def create
    attendee = Attendee.find_by_email(params[:email])
    if attendee && attendee.authenticate(params[:password])
      session[:attendee_id] = attendee.id
      redirect_to root_url
    else
      flash.now[:alert] = "Email or password is invalid"
      respond_to do |format|
        format.html { render "new" }
        format.turbo_stream { render turbo_stream: turbo_stream.update("flash_messages", partial: "flash_messages") }
      end
    end
  end

  def destroy
    session[:attendee_id] = nil
    redirect_to root_url
  end
end
