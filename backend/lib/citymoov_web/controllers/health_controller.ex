defmodule CitymoovWeb.HealthController do
  use CitymoovWeb, :controller

  def check(conn, _params) do
    json(conn, %{status: "ok", timestamp: DateTime.utc_now()})
  end
end
