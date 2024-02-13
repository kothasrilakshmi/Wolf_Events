class SessionsController < ApplicationController
  skip_before_action :authorized, only: [:new, :create]

  def new
  end

  def create
    attendee = Attendee.find_by_email(params[:email])
    puts(params[:password])
    puts(params[:email])
    puts(attendee.password_digest)
    puts(attendee)
    if attendee && attendee.authenticate(params[:password])
      session[:attendee_id] = attendee.id
      redirect_to root_url
    else
      puts("Hello")
      flash.now[:alert] = "Email or password is invalid"
      render "new"
    end
  end

  def destroy
    session[:attendee_id] = nil
    redirect_to root_url
  end
end
