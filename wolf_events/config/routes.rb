Rails.application.routes.draw do
  get 'transactions/new'
  get 'transactions/create'
  # Sessions and Home
  get 'sessions/new'
  get 'home/index'
  root "home#index"
  resources :sessions, only: [:new, :create, :destroy]
  
  # Sign up and Login/Logout
  get 'signup', to: "attendees#new", as: 'signup'
  get 'login', to: "sessions#new", as: 'login'
  get 'logout', to: "sessions#destroy", as: 'logout'
  
  # Reviews, Rooms, Attendees, and Admins
  resources :reviews
  resources :rooms
  resources :attendees
  resources :admins, only: [:show, :edit, :update]

  # Events, Transactions, and Event Tickets
  resources :events do
    resources :transactions, only: [:new, :create]
    get 'my_tickets', on: :collection
    delete 'cancel_ticket', on: :member
  end
  
  resources :event_tickets do
    get :confirmation, on: :collection # This should not be expecting an ID
  end

  resources :admins do
    collection do
      get 'tickets', action: :show_all_tickets # This maps to the show_all_tickets action
    end
  end
  

  # Custom routes for tickets
  get 'my_tickets', to: 'events#my_tickets', as: 'my_tickets'
  delete 'cancel_ticket/:id', to: 'events#cancel_ticket', as: 'cancel_ticket'

  get 'admins/tickets', to: 'admins#show_all_tickets', as: 'admin_tickets'
  
  # Health Check route
  get "up" => "rails/health#show", as: :rails_health_check
end
