defmodule Citymoov.Accounts do
  @moduledoc """
  The Accounts context.
  """

  import Ecto.Query, warn: false
  alias Citymoov.Repo
  alias Citymoov.Accounts.User

  def get_user!(id), do: Repo.get!(User, id)

  def get_user(id), do: Repo.get(User, id)

  def get_user_by_phone(phone) do
    Repo.get_by(User, phone: phone)
  end

  def get_user_by_email(email) do
    Repo.get_by(User, email: email)
  end

  def create_user(attrs \\ %{}) do
    %User{}
    |> User.changeset(attrs)
    |> Repo.insert()
  end

  def verify_password(user, password) do
    if user.password_hash do
      Bcrypt.verify_pass(password, user.password_hash)
    else
      false
    end
  end

  def update_user(%User{} = user, attrs) do
    user
    |> User.changeset(attrs)
    |> Repo.update()
  end

  def verify_phone(%User{} = user) do
    update_user(user, %{phone_verified: true, status: :active})
  end

  def update_status(%User{} = user, status) do
    update_user(user, %{status: status})
  end

  def list_drivers do
    Repo.all(from u in User, where: u.role == :driver)
  end

  def list_active_drivers do
    Repo.all(
      from u in User,
        where: u.role == :driver and u.status == :active and u.available == true
    )
  end

  def list_pending_drivers do
    Repo.all(
      from u in User,
        where: u.role == :driver and u.status == :pending
    )
  end
end
