defmodule Citymoov.Rides.Rating do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :id, autogenerate: true}
  schema "ratings" do
    field :score, :integer
    field :comment, :string
    field :rated_by, Ecto.Enum, values: [:rider, :driver]

    belongs_to :ride, Citymoov.Rides.Ride
    belongs_to :user, Citymoov.Accounts.User

    timestamps()
  end

  def changeset(rating, attrs) do
    rating
    |> cast(attrs, [:ride_id, :user_id, :score, :comment, :rated_by])
    |> validate_required([:ride_id, :user_id, :score, :rated_by])
    |> validate_number(:score, greater_than_or_equal_to: 1, less_than_or_equal_to: 5)
  end
end
