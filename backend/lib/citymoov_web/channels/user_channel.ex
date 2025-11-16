defmodule CitymoovWeb.UserChannel do
  use CitymoovWeb, :channel

  def join("user:" <> user_id, _payload, socket) do
    {:ok, socket |> assign(:user_id, user_id)}
  end

  def handle_in("ping", _payload, socket) do
    {:reply, {:ok, %{message: "pong"}}, socket}
  end
end
