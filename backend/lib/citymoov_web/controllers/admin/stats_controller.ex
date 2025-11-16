defmodule CitymoovWeb.Admin.StatsController do
  use CitymoovWeb, :controller

  import Ecto.Query
  alias Citymoov.Repo
  alias Citymoov.Rides.Ride
  alias Citymoov.Payments.Payment
  alias Citymoov.Accounts.User

  def index(conn, _params) do
    stats = %{
      total_users: Repo.aggregate(User, :count, :id),
      total_drivers: Repo.aggregate(from(u in User, where: u.role == ^:driver), :count, :id),
      total_rides: Repo.aggregate(Ride, :count, :id),
      completed_rides: Repo.aggregate(from(r in Ride, where: r.status == ^:completed), :count, :id),
      total_revenue: Repo.aggregate(
        from(p in Payment, where: p.status == ^:completed, select: sum(p.amount)),
        :sum,
        :amount
      ) || 0,
      pending_drivers: Repo.aggregate(
        from(u in User, where: u.role == ^:driver and u.status == ^:pending),
        :count,
        :id
      )
    }

    json(conn, stats)
  end
end
