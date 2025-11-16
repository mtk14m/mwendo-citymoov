defmodule Citymoov.Rides do
  @moduledoc """
  The Rides context.
  """

  import Ecto.Query, warn: false
  alias Citymoov.Repo
  alias Citymoov.Rides.Ride
  alias Citymoov.Rides.Rating
  alias Citymoov.Matching

  def list_rides(user_id, role \\ nil) do
    query =
      case role do
        :rider -> from r in Ride, where: r.rider_id == ^user_id
        :driver -> from r in Ride, where: r.driver_id == ^user_id
        _ -> from r in Ride, where: r.rider_id == ^user_id or r.driver_id == ^user_id
      end

    Repo.all(query |> order_by(desc: :inserted_at))
  end

  def get_ride!(id), do: Repo.get!(Ride, id)

  def get_ride(id), do: Repo.get(Ride, id)

  def create_ride(attrs \\ %{}) do
    with {:ok, ride} <- %Ride{}
         |> Ride.changeset(attrs)
         |> Repo.insert() do
      # Find and assign driver
      case Matching.find_driver(ride) do
        {:ok, driver} ->
          update_ride(ride, %{driver_id: driver.id, status: :accepted})
        {:error, _} ->
          {:ok, ride}
      end
    end
  end

  def update_ride(%Ride{} = ride, attrs) do
    ride
    |> Ride.changeset(attrs)
    |> Repo.update()
  end

  def cancel_ride(%Ride{} = ride, cancelled_by, reason \\ nil) do
    update_ride(ride, %{
      status: :cancelled,
      cancelled_by: cancelled_by,
      cancellation_reason: reason
    })
  end

  def accept_ride(%Ride{} = ride, driver_id) do
    update_ride(ride, %{driver_id: driver_id, status: :accepted})
  end

  def start_ride(%Ride{} = ride) do
    update_ride(ride, %{status: :in_progress})
  end

  def complete_ride(%Ride{} = ride, attrs) do
    ride
    |> Ride.changeset(Map.merge(attrs, %{status: :completed}))
    |> Repo.update()
  end

  def create_rating(attrs \\ %{}) do
    %Rating{}
    |> Rating.changeset(attrs)
    |> Repo.insert()
  end

  def get_rating_by_ride(ride_id) do
    Repo.get_by(Rating, ride_id: ride_id)
  end
end
