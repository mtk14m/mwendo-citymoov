defmodule Citymoov.Rides.Ride do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :id, autogenerate: true}
  schema "rides" do
    field :start_lat, :decimal
    field :start_lng, :decimal
    field :start_address, :string
    field :end_lat, :decimal
    field :end_lng, :decimal
    field :end_address, :string
    field :status, Ecto.Enum, values: [:pending, :accepted, :in_progress, :completed, :cancelled], default: :pending
    field :price, :decimal
    field :estimated_price, :decimal
    field :distance, :decimal
    field :duration, :integer
    field :payment_method, Ecto.Enum, values: [:cash, :mobile_money, :card]
    field :vehicle_type, Ecto.Enum, values: [:standard, :premium, :xl], default: :standard
    field :cancelled_by, Ecto.Enum, values: [:rider, :driver, :system]
    field :cancellation_reason, :string

    belongs_to :rider, Citymoov.Accounts.User
    belongs_to :driver, Citymoov.Accounts.User
    has_one :payment, Citymoov.Payments.Payment
    has_one :rating, Citymoov.Rides.Rating

    timestamps()
  end

  def changeset(ride, attrs) do
    ride
    |> cast(attrs, [
      :rider_id, :driver_id, :start_lat, :start_lng, :start_address,
      :end_lat, :end_lng, :end_address, :status, :price, :estimated_price,
      :distance, :duration, :payment_method, :vehicle_type, :cancelled_by,
      :cancellation_reason
    ])
    |> validate_required([:rider_id, :start_lat, :start_lng, :start_address])
    |> validate_number(:start_lat, greater_than: -90, less_than: 90)
    |> validate_number(:start_lng, greater_than: -180, less_than: 180)
    |> validate_number(:price, greater_than_or_equal_to: 0)
  end
end
