defmodule CitymoovWeb.DriverController do
  use CitymoovWeb, :controller

  alias Citymoov.Accounts
  alias Citymoov.Rides
  alias Citymoov.Geolocation
  alias Citymoov.Notifications

  def me(conn, _params) do
    user = Guardian.Plug.current_resource(conn)
    json(conn, user)
  end

  def update_availability(conn, %{"available" => available}) do
    user = Guardian.Plug.current_resource(conn)

    case Accounts.update_user(user, %{available: available}) do
      {:ok, user} ->
        json(conn, user)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end

  def accept_ride(conn, %{"id" => id}) do
    user = Guardian.Plug.current_resource(conn)
    ride = Rides.get_ride!(id)

    case Rides.accept_ride(ride, user.id) do
      {:ok, ride} ->
        Notifications.notify_ride_accepted(ride, user)
        json(conn, ride)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end

  def reject_ride(conn, %{"id" => id}) do
    ride = Rides.get_ride!(id)
    Rides.cancel_ride(ride, :driver, "Driver rejected")
    json(conn, %{message: "Ride rejected"})
  end

  def start_ride(conn, %{"id" => id}) do
    ride = Rides.get_ride!(id)

    case Rides.start_ride(ride) do
      {:ok, ride} ->
        Notifications.notify_ride_started(ride)
        json(conn, ride)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end

  def complete_ride(conn, %{"id" => id, "ride" => ride_params}) do
    ride = Rides.get_ride!(id)

    case Rides.complete_ride(ride, ride_params) do
      {:ok, ride} ->
        Notifications.notify_ride_completed(ride)
        json(conn, ride)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end

  def update_location(conn, %{"lat" => lat, "lng" => lng}) do
    user = Guardian.Plug.current_resource(conn)
    Geolocation.update_driver_location(user.id, lat, lng)
    json(conn, %{message: "Location updated"})
  end

  def earnings(conn, _params) do
    user = Guardian.Plug.current_resource(conn)
    rides = Rides.list_rides(user.id, :driver)
    completed_rides = Enum.filter(rides, fn r -> r.status == :completed end)
    total = Enum.reduce(completed_rides, 0, fn r, acc -> acc + Decimal.to_float(r.price || 0) end)

    json(conn, %{
      total_earnings: total,
      total_rides: length(completed_rides),
      rides: completed_rides
    })
  end
end
