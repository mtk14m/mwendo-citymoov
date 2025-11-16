defmodule CitymoovWeb.AuthController do
  use CitymoovWeb, :controller

  alias Citymoov.Accounts
  alias Citymoov.Auth
  alias Citymoov.Notifications

  def request_otp(conn, %{"phone" => phone}) do
    with {:ok, code} <- Auth.generate_otp(phone),
         {:ok, _} <- Notifications.send_otp(phone, code) do
      json(conn, %{message: "OTP sent", phone: phone})
    else
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{error: reason})
    end
  end

  def verify_otp(conn, %{"phone" => phone, "code" => code}) do
    case Auth.verify_otp(phone, code) do
      {:ok, user} ->
        {:ok, token, _claims} = CitymoovWeb.Auth.Guardian.encode_and_sign(user)
        json(conn, %{token: token, user: user})
      {:error, reason} ->
        conn
        |> put_status(:unauthorized)
        |> json(%{error: reason})
    end
  end

  def refresh(conn, _params) do
    user = Guardian.Plug.current_resource(conn)
    {:ok, token, _claims} = CitymoovWeb.Auth.Guardian.encode_and_sign(user)
    json(conn, %{token: token})
  end
end
