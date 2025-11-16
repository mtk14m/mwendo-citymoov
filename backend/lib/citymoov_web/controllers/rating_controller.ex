defmodule CitymoovWeb.RatingController do
  use CitymoovWeb, :controller

  alias Citymoov.Rides

  def create(conn, %{"id" => ride_id, "rating" => rating_params}) do
    user = Guardian.Plug.current_resource(conn)
    ride = Rides.get_ride!(ride_id)

    rated_by = if user.id == ride.rider_id, do: :rider, else: :driver
    rated_user_id = if rated_by == :rider, do: ride.driver_id, else: ride.rider_id

    rating_params =
      rating_params
      |> Map.put("ride_id", ride_id)
      |> Map.put("user_id", rated_user_id)
      |> Map.put("rated_by", rated_by)

    case Rides.create_rating(rating_params) do
      {:ok, rating} ->
        json(conn, rating)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end
end
