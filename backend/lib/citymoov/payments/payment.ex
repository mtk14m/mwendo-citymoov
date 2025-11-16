defmodule Citymoov.Payments.Payment do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :id, autogenerate: true}
  schema "payments" do
    field :amount, :decimal
    field :method, Ecto.Enum, values: [:cash, :mobile_money, :card]
    field :status, Ecto.Enum, values: [:pending, :completed, :failed, :refunded], default: :pending
    field :transaction_id, :string
    field :flutterwave_ref, :string
    field :currency, :string, default: "XOF"

    belongs_to :ride, Citymoov.Rides.Ride
    belongs_to :user, Citymoov.Accounts.User

    timestamps()
  end

  def changeset(payment, attrs) do
    payment
    |> cast(attrs, [
      :ride_id, :user_id, :amount, :method, :status, :transaction_id,
      :flutterwave_ref, :currency
    ])
    |> validate_required([:ride_id, :amount, :method])
    |> validate_number(:amount, greater_than: 0)
  end
end
