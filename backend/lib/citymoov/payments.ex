defmodule Citymoov.Payments do
  @moduledoc """
  The Payments context.
  """

  import Ecto.Query, warn: false
  alias Citymoov.Repo
  alias Citymoov.Payments.Payment
  alias Citymoov.Payments.Flutterwave

  def list_payments(user_id \\ nil) do
    query =
      if user_id do
        from p in Payment, where: p.user_id == ^user_id
      else
        from p in Payment
      end

    Repo.all(query |> order_by(desc: :inserted_at))
  end

  def get_payment!(id), do: Repo.get!(Payment, id)

  def create_payment(attrs \\ %{}) do
    %Payment{}
    |> Payment.changeset(attrs)
    |> Repo.insert()
  end

  def update_payment(%Payment{} = payment, attrs) do
    payment
    |> Payment.changeset(attrs)
    |> Repo.update()
  end

  def init_flutterwave_payment(ride_id, amount, phone) do
    case Flutterwave.init_payment(%{
           ride_id: ride_id,
           amount: amount,
           phone: phone
         }) do
      {:ok, response} ->
        create_payment(%{
          ride_id: ride_id,
          amount: amount,
          method: :mobile_money,
          status: :pending,
          flutterwave_ref: response["data"]["tx_ref"]
        })
      error -> error
    end
  end

  def confirm_cash_payment(ride_id) do
    payment = Repo.get_by(Payment, ride_id: ride_id)
    if payment do
      update_payment(payment, %{status: :completed, method: :cash})
    else
      {:error, :not_found}
    end
  end

  def handle_flutterwave_webhook(params) do
    case params["status"] do
      "successful" ->
        payment = Repo.get_by(Payment, flutterwave_ref: params["tx_ref"])
        if payment do
          update_payment(payment, %{
            status: :completed,
            transaction_id: params["transaction_id"]
          })
        else
          {:error, :not_found}
        end
      _ ->
        {:ok, :ignored}
    end
  end
end
