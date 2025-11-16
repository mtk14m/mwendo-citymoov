defmodule Citymoov.Repo.Migrations.CreateUsers do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :phone, :string, null: false
      add :email, :string
      add :first_name, :string
      add :last_name, :string
      add :avatar_url, :string
      add :role, :string, null: false, default: "rider"
      add :status, :string, null: false, default: "pending"
      add :phone_verified, :boolean, default: false
      add :fcm_token, :string
      add :language, :string, default: "fr"

      # Driver specific
      add :license_number, :string
      add :license_expiry, :date
      add :vehicle_make, :string
      add :vehicle_model, :string
      add :vehicle_year, :integer
      add :vehicle_plate, :string
      add :vehicle_color, :string
      add :available, :boolean, default: false
      add :rating, :decimal, precision: 3, scale: 2, default: 0.0
      add :total_rides, :integer, default: 0

      timestamps()
    end

    create unique_index(:users, [:phone])
    create index(:users, [:role, :status])
    create index(:users, [:role, :available])
  end
end
