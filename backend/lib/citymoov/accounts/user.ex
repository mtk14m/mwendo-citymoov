defmodule Citymoov.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset
  @derive {Jason.Encoder, except: [:password_hash, :__meta__, :__struct__]}

  @primary_key {:id, :id, autogenerate: true}
  schema "users" do
    field :phone, :string
    field :email, :string
    field :password_hash, :string
    field :password, :string, virtual: true
    field :first_name, :string
    field :last_name, :string
    field :avatar_url, :string
    field :role, Ecto.Enum, values: [:rider, :driver, :admin], default: :rider
    field :status, Ecto.Enum, values: [:pending, :active, :banned], default: :pending
    field :phone_verified, :boolean, default: false
    field :fcm_token, :string
    field :language, :string, default: "fr"

    # Driver specific fields
    field :license_number, :string
    field :license_expiry, :date
    field :vehicle_make, :string
    field :vehicle_model, :string
    field :vehicle_year, :integer
    field :vehicle_plate, :string
    field :vehicle_color, :string
    field :available, :boolean, default: false
    field :rating, :decimal, default: 0.0
    field :total_rides, :integer, default: 0

    timestamps()
  end

  def changeset(user, attrs) do
    user
    |> cast(attrs, [
      :phone, :email, :password, :password_hash, :first_name, :last_name, :avatar_url, :role, :status,
      :phone_verified, :fcm_token, :language, :license_number, :license_expiry,
      :vehicle_make, :vehicle_model, :vehicle_year, :vehicle_plate, :vehicle_color,
      :available, :rating, :total_rides
    ])
    |> validate_required([:role])
    |> validate_format(:phone, ~r/^\+?[1-9]\d{1,14}$/, message: "doit être un numéro de téléphone valide")
    |> validate_email()
    |> hash_password()
    |> unique_constraint(:phone)
    |> unique_constraint(:email)
  end

  defp validate_email(changeset) do
    case get_field(changeset, :email) do
      nil -> changeset
      email when is_binary(email) and email != "" ->
        validate_format(changeset, :email, ~r/^[^\s]+@[^\s]+$/, message: "doit être une adresse email valide")
      _ -> changeset
    end
  end

  defp hash_password(changeset) do
    case changeset do
      %Ecto.Changeset{valid?: true, changes: %{password: password}} ->
        put_change(changeset, :password_hash, Bcrypt.hash_pwd_salt(password))
      _ ->
        changeset
    end
  end
end
