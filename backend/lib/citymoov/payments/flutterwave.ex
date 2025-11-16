defmodule Citymoov.Payments.Flutterwave do
  @moduledoc """
  Flutterwave payment integration
  """

  alias Citymoov.Payments.Flutterwave.Client

  def init_payment(%{ride_id: ride_id, amount: amount, phone: phone}) do
    tx_ref = "TX-#{ride_id}-#{System.system_time(:second)}"

    body = %{
      tx_ref: tx_ref,
      amount: Decimal.to_float(amount),
      currency: "XOF",
      payment_options: "mobilemoneyfrancophone",
      redirect_url: "#{System.get_env("API_URL", "http://localhost:4000")}/api/payments/callback",
      customer: %{
        phone_number: phone,
        email: "rider@citymoov.com"
      },
      customizations: %{
        title: "CityMoov - Paiement Course",
        description: "Paiement pour votre course"
      }
    }

    Client.post("/v3/payments", body)
  end

  def verify_transaction(transaction_id) do
    Client.get("/v3/transactions/#{transaction_id}/verify")
  end
end
