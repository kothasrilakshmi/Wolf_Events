Rails.application.routes.draw do
  
  # Sessions and Home
  get 'sessions/new'
  get 'home/index'
  resources :reviews do
    collection do
      get :my_reviews
    end
  end
  get 'rooms/search', to: 'rooms#search', as: 'search_rooms'
  get 'rooms/available', to: 'rooms#available', as: 'available_rooms'
  get 'rooms/select_room', to: 'rooms#select_room', as: 'select_room'
  get 'attendees/search_events_by_attendeename', to: 'attendees#search_events_by_attendeename', as: 'search_events_by_attendeename'
  resources :rooms
  get 'event_tickets/attendee_tickets', to: 'event_tickets#attendee_tickets', as: 'attendee_tickets'
  resources :event_tickets
  resources :events do
    post 'book_ticket', on: :member
    get 'my_tickets', on: :collection
    delete 'cancel_ticket', on: :member
  end
  resources :attendees
  resources :admins,only: [:show, :edit, :update]
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.


  # Defines the root path route ("/")
  root "home#index"
 
  
  # Sign up and Login/Logout
  get 'signup', to: "attendees#new", as: 'signup'
  get 'login', to: "sessions#new", as: 'login'
  get 'logout', to: "sessions#destroy", as: 'logout'
  resources :sessions, only: [:new, :create, :destroy]
  
  # Reviews, Rooms, Attendees, and Admins
  resources :reviews
  resources :rooms
  resources :attendees
  resources :event_tickets
  resources :admins, only: [:show, :edit, :update]

  # Events, Transactions, and Event Tickets
  resources :events do
    post 'book_ticket', on: :member
    resources :event_tickets, only: [:new, :create], shallow: true
    get 'my_tickets', on: :collection  # To view tickets of the current user
    delete 'cancel_ticket/:ticket_id', to: "events#cancel_ticket", as: 'event_cancel_ticket', on: :member
  end
  
  resources :event_tickets do
    member do
      get :confirmation # Now expecting an ID, making more sense for individual tickets
      post :cancel
    end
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