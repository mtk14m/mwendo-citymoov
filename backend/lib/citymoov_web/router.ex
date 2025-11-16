defmodule CitymoovWeb.Router do
  use CitymoovWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
    plug CitymoovWeb.Plugs.CORS
  end

  pipeline :auth do
    plug CitymoovWeb.Auth.Pipeline
  end

  scope "/api", CitymoovWeb do
    pipe_through :api

    # Public routes
    post "/auth/request_otp", AuthController, :request_otp
    post "/auth/verify_otp", AuthController, :verify_otp
    post "/auth/refresh", AuthController, :refresh

    # Protected routes
    scope "/" do
      pipe_through :auth

      # User routes
      get "/users/me", UserController, :me
      put "/users/me", UserController, :update
      post "/users/me/avatar", UserController, :upload_avatar

      # Ride routes
      post "/rides", RideController, :create
      get "/rides", RideController, :index
      get "/rides/:id", RideController, :show
      patch "/rides/:id/cancel", RideController, :cancel
      get "/rides/:id/status", RideController, :status

      # Driver routes
      patch "/drivers/availability", DriverController, :update_availability
      get "/drivers/me", DriverController, :me
      patch "/rides/:id/accept", DriverController, :accept_ride
      patch "/rides/:id/reject", DriverController, :reject_ride
      patch "/rides/:id/start", DriverController, :start_ride
      patch "/rides/:id/complete", DriverController, :complete_ride
      post "/drivers/location", DriverController, :update_location
      get "/drivers/earnings", DriverController, :earnings

      # Payment routes
      post "/payments/flutterwave", PaymentController, :init_flutterwave
      post "/payments/cash", PaymentController, :confirm_cash
      get "/payments", PaymentController, :index

      # Rating routes
      post "/rides/:id/rate", RatingController, :create
    end
  end

  # Admin routes
  scope "/api/admin", CitymoovWeb.Admin, as: :admin do
    pipe_through :api

    # Public admin auth route (must be before :auth pipeline)
    post "/auth/login", AuthController, :login

    # Protected admin routes
    pipe_through :auth

    get "/users", UserController, :index
    patch "/users/:id/status", UserController, :update_status
    get "/drivers/pending", DriverController, :pending
    patch "/drivers/:id/approve", DriverController, :approve
    patch "/drivers/:id/reject", DriverController, :reject
    get "/rides", RideController, :index
    get "/rides/:id", RideController, :show
    get "/stats", StatsController, :index
    get "/payments", PaymentController, :index
  end

  # Health check
  get "/health", CitymoovWeb.HealthController, :check
end
