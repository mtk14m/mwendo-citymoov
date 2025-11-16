defmodule CitymoovWeb.Admin.UserController do
  use CitymoovWeb, :controller

  alias Citymoov.Accounts
  alias Citymoov.Repo
  import Ecto.Query

  def index(conn, _params) do
    users = Repo.all(from u in Citymoov.Accounts.User, order_by: [desc: u.inserted_at])
    json(conn, users)
  end

  def update_status(conn, %{"id" => id, "status" => status}) do
    user = Accounts.get_user!(id)

    case Accounts.update_status(user, String.to_existing_atom(status)) do
      {:ok, user} ->
        json(conn, user)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end
end
