defmodule CitymoovWeb.UserSocket do
  use Phoenix.Socket

  channel "ride:*", CitymoovWeb.RideChannel
  channel "user:*", CitymoovWeb.UserChannel

  @impl true
  def connect(_params, socket, _connect_info) do
    {:ok, socket}
  end

  @impl true
  def id(_socket), do: nil
end
