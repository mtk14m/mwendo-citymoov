defmodule Citymoov.Geolocation do
  @moduledoc """
  Geolocation utilities
  """

  alias Citymoov.Repo
  alias Redix

  @earth_radius_km 6371

  def get_driver_location(driver_id) do
    case Redix.command(:redix, ["GET", "driver:location:#{driver_id}"]) do
      {:ok, nil} -> %{lat: 0.0, lng: 0.0}
      {:ok, location_json} ->
        Jason.decode!(location_json)
        |> Map.update("lat", 0.0, &String.to_float/1)
        |> Map.update("lng", 0.0, &String.to_float/1)
        |> Map.new(fn {k, v} -> {String.to_atom(k), v} end)
      _ -> %{lat: 0.0, lng: 0.0}
    end
  end

  def update_driver_location(driver_id, lat, lng) do
    location = %{lat: lat, lng: lng, updated_at: DateTime.utc_now()}
    location_json = Jason.encode!(location)

    Redix.command(:redix, [
      "SET",
      "driver:location:#{driver_id}",
      location_json,
      "EX",
      3600
    ])
  end

  def calculate_distance({lat1, lng1}, {lat2, lng2}) do
    dlat = deg2rad(lat2 - lat1)
    dlng = deg2rad(lng2 - lng1)

    a =
      :math.sin(dlat / 2) * :math.sin(dlat / 2) +
        :math.cos(deg2rad(lat1)) * :math.cos(deg2rad(lat2)) *
        :math.sin(dlng / 2) * :math.sin(dlng / 2)

    c = 2 * :math.atan2(:math.sqrt(a), :math.sqrt(1 - a))
    @earth_radius_km * c
  end

  defp deg2rad(deg), do: deg * (:math.pi() / 180)
end
