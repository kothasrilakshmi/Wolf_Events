class ApplicationController < ActionController::Base
    helper_method :current_user
    before_action :authorized
    helper_method :logged_in?
    helper_method :is_admin?
    def current_user
      if session[:attendee_id]
        @current_user ||= Attendee.find_by(id: session[:attendee_id])
      else
        @current_user = nil
      end
    end
    def logged_in?
      !current_user.nil?
    end
    def is_admin?
      if (logged_in?)
        current_user.email=="admin@gmail.com"
      end
    end
   
    def authorized
      redirect_to root_path unless logged_in?
    end
   
  end
  