defmodule Citymoov.Notifications.SMS do
  @moduledoc """
  SMS notifications via Twilio
  """

  use Tesla

  plug Tesla.Middleware.BaseUrl, "https://api.twilio.com/2010-04-01"
  plug Tesla.Middleware.BasicAuth,
    username: Application.get_env(:citymoov, :twilio)[:account_sid],
    password: Application.get_env(:citymoov, :twilio)[:auth_token]

  def send(to, message) do
    account_sid = Application.get_env(:citymoov, :twilio)[:account_sid]
    from = Application.get_env(:citymoov, :twilio)[:phone_number]

    body = %{
      "To" => to,
      "From" => from,
      "Body" => message
    }

    case Tesla.post("/Accounts/#{account_sid}/Messages.json", body, headers: [{"Content-Type", "application/x-www-form-urlencoded"}]) do
      {:ok, %{status: 201}} -> {:ok, :sent}
      error -> error
    end
  end
end
