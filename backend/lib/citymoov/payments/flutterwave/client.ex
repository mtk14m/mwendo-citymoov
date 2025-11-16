defmodule Citymoov.Payments.Flutterwave.Client do
  @moduledoc """
  HTTP client for Flutterwave API
  """

  use Tesla

  plug Tesla.Middleware.BaseUrl, "https://api.flutterwave.com"
  plug Tesla.Middleware.Headers, [
    {"Authorization", "Bearer #{Application.get_env(:citymoov, :flutterwave)[:secret_key]}"},
    {"Content-Type", "application/json"}
  ]
  plug Tesla.Middleware.JSON

  def post(path, body) do
    case Tesla.post(path, body) do
      {:ok, %{status: 200, body: body}} -> {:ok, body}
      {:ok, %{status: status, body: body}} -> {:error, {status, body}}
      error -> error
    end
  end

  def get(path) do
    case Tesla.get(path) do
      {:ok, %{status: 200, body: body}} -> {:ok, body}
      {:ok, %{status: status, body: body}} -> {:error, {status, body}}
      error -> error
    end
  end
end
