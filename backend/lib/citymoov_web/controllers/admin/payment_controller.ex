defmodule CitymoovWeb.Admin.PaymentController do
  use CitymoovWeb, :controller

  alias Citymoov.Payments

  def index(conn, _params) do
    payments = Payments.list_payments()
    json(conn, payments)
  end
end
