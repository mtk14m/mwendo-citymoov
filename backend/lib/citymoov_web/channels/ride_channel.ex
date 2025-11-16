defmodule CitymoovWeb.RideChannel do
  use CitymoovWeb, :channel

  alias Citymoov.Rides

  def join("ride:" <> ride_id, _payload, socket) do
    ride = Rides.get_ride(String.to_integer(ride_id))
    {:ok, socket |> assign(:ride_id, ride_id)}
  end

  def handle_in("location_update", %{"lat" => lat, "lng" => lng}, socket) do
    broadcast(socket, "location_update", %{lat: lat, lng: lng})
    {:noreply, socket}
  end

  def handle_in("status_update", %{"status" => status}, socket) do
    broadcast(socket, "status_update", %{status: status})
    {:noreply, socket}
  end
end
