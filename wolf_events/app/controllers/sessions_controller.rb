class SessionsController < ApplicationController
  skip_before_action :authorized, only: [:new, :create]

  def new
  end

  def create
    attendee = Attendee.find_by_email(params[:email])
    admin = Admin.find_by_email(params[:email])
    if attendee && attendee.authenticate(params[:password])
      session[:attendee_id] = attendee.id
      session[:admin_id] = nil
      redirect_to root_url
    elsif admin && admin.authenticate(params[:password])
       session[:admin_id] = admin.id
       session[:attendee_id] = nil
       redirect_to root_url
    else
      flash[:alert] = "Email or password is invalid"
      render "new"
    end
  end

  def destroy
    session[:attendee_id] = nil
    session[:admin_id] = nil
    redirect_to root_url
  end
end
