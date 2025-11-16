defmodule CitymoovWeb.UserController do
  use CitymoovWeb, :controller

  alias Citymoov.Accounts

  def me(conn, _params) do
    user = Guardian.Plug.current_resource(conn)
    json(conn, user)
  end

  def update(conn, %{"user" => user_params}) do
    user = Guardian.Plug.current_resource(conn)

    case Accounts.update_user(user, user_params) do
      {:ok, user} ->
        json(conn, user)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end

  def upload_avatar(conn, %{"avatar" => avatar}) do
    # TODO: Implement file upload to S3 or similar
    user = Guardian.Plug.current_resource(conn)
    json(conn, %{message: "Avatar upload not yet implemented"})
  end
end
