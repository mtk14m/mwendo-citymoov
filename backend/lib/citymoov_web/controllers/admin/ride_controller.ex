defmodule CitymoovWeb.Admin.RideController do
  use CitymoovWeb, :controller

  alias Citymoov.Rides

  def index(conn, _params) do
    rides = Rides.list_rides(nil)
    json(conn, rides)
  end

  def show(conn, %{"id" => id}) do
    ride = Rides.get_ride!(id)
    json(conn, ride)
  end
end
