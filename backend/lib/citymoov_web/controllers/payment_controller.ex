defmodule CitymoovWeb.PaymentController do
  use CitymoovWeb, :controller

  alias Citymoov.Payments
  alias Citymoov.Rides

  def init_flutterwave(conn, %{"ride_id" => ride_id}) do
    user = Guardian.Plug.current_resource(conn)
    ride = Rides.get_ride!(ride_id)

    case Payments.init_flutterwave_payment(ride_id, ride.price, user.phone) do
      {:ok, payment} ->
        json(conn, payment)
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{error: reason})
    end
  end

  def confirm_cash(conn, %{"ride_id" => ride_id}) do
    case Payments.confirm_cash_payment(ride_id) do
      {:ok, payment} ->
        json(conn, payment)
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{error: reason})
    end
  end

  def index(conn, _params) do
    user = Guardian.Plug.current_resource(conn)
    payments = Payments.list_payments(user.id)
    json(conn, payments)
  end
end
