defmodule Citymoov.Notifications.Push do
  @moduledoc """
  Push notifications via Firebase Cloud Messaging
  """

  use Tesla

  alias Citymoov.Accounts

  plug Tesla.Middleware.BaseUrl, "https://fcm.googleapis.com"
  plug Tesla.Middleware.Headers, [
    {"Authorization", "key=#{Application.get_env(:citymoov, :firebase)[:server_key]}"},
    {"Content-Type", "application/json"}
  ]
  plug Tesla.Middleware.JSON

  def send(user_id, title, body) do
    user = Accounts.get_user(user_id)

    if user && user.fcm_token do
      payload = %{
        to: user.fcm_token,
        notification: %{
          title: title,
          body: body
        },
        data: %{
          type: "ride_update"
        }
      }

      case Tesla.post("/fcm/send", payload) do
        {:ok, %{status: 200}} -> {:ok, :sent}
        error -> error
      end
    else
      {:error, :no_fcm_token}
    end
  end
end
