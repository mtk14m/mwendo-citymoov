defmodule Citymoov.Matching do
  @moduledoc """
  Driver matching algorithm
  """

  import Ecto.Query
  alias Citymoov.Repo
  alias Citymoov.Accounts
  alias Citymoov.Rides.Ride
  alias Citymoov.Geolocation

  @radius_km 5

  def find_driver(%Ride{} = ride) do
    available_drivers = Accounts.list_active_drivers()

    drivers_with_distance =
      available_drivers
      |> Enum.map(fn driver ->
        location = Geolocation.get_driver_location(driver.id)
        distance = Geolocation.calculate_distance(
          {Decimal.to_float(ride.start_lat), Decimal.to_float(ride.start_lng)},
          {location.lat, location.lng}
        )
        {driver, distance}
      end)
      |> Enum.filter(fn {_driver, distance} -> distance <= @radius_km end)
      |> Enum.sort_by(fn {_driver, distance} -> distance end)

    case drivers_with_distance do
      [{driver, _distance} | _] -> {:ok, driver}
      [] -> {:error, :no_driver_available}
    end
  end

  def find_drivers_nearby(lat, lng, radius \\ @radius_km) do
    available_drivers = Accounts.list_active_drivers()

    Enum.filter(available_drivers, fn driver ->
      location = Geolocation.get_driver_location(driver.id)
      distance = Geolocation.calculate_distance(
        {lat, lng},
        {location.lat, location.lng}
      )
      distance <= radius
    end)
  end
end
