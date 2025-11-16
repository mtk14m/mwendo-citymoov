defmodule CitymoovWeb.RideController do
  use CitymoovWeb, :controller

  alias Citymoov.Rides
  alias Citymoov.Pricing

  def create(conn, %{"ride" => ride_params}) do
    user = Guardian.Plug.current_resource(conn)

    ride_params =
      ride_params
      |> Map.put("rider_id", user.id)
      |> Map.put("estimated_price", Pricing.calculate_price(ride_params))

    case Rides.create_ride(ride_params) do
      {:ok, ride} ->
        conn
        |> put_status(:created)
        |> json(ride)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end

  def index(conn, _params) do
    user = Guardian.Plug.current_resource(conn)
    role = if user.role == :driver, do: :driver, else: :rider
    rides = Rides.list_rides(user.id, role)
    json(conn, rides)
  end

  def show(conn, %{"id" => id}) do
    ride = Rides.get_ride!(id)
    json(conn, ride)
  end

  def cancel(conn, %{"id" => id, "reason" => reason}) do
    user = Guardian.Plug.current_resource(conn)
    ride = Rides.get_ride!(id)

    cancelled_by = if user.id == ride.rider_id, do: :rider, else: :driver

    case Rides.cancel_ride(ride, cancelled_by, reason) do
      {:ok, ride} ->
        json(conn, ride)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end

  def status(conn, %{"id" => id}) do
    ride = Rides.get_ride!(id)
    json(conn, %{status: ride.status, ride: ride})
  end
end
