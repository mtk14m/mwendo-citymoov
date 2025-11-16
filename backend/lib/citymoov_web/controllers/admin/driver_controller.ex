defmodule CitymoovWeb.Admin.DriverController do
  use CitymoovWeb, :controller

  alias Citymoov.Accounts

  def pending(conn, _params) do
    drivers = Accounts.list_pending_drivers()
    json(conn, drivers)
  end

  def approve(conn, %{"id" => id}) do
    driver = Accounts.get_user!(id)

    case Accounts.update_status(driver, :active) do
      {:ok, driver} ->
        json(conn, driver)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end

  def reject(conn, %{"id" => id}) do
    driver = Accounts.get_user!(id)

    case Accounts.update_status(driver, :banned) do
      {:ok, driver} ->
        json(conn, driver)
      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset.errors})
    end
  end
end
