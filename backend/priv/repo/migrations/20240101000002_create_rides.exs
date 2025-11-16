defmodule Citymoov.Repo.Migrations.CreateRides do
  use Ecto.Migration

  def change do
    create table(:rides) do
      add :rider_id, references(:users, on_delete: :nothing), null: false
      add :driver_id, references(:users, on_delete: :nothing)
      add :start_lat, :decimal, precision: 10, scale: 7, null: false
      add :start_lng, :decimal, precision: 10, scale: 7, null: false
      add :start_address, :string, null: false
      add :end_lat, :decimal, precision: 10, scale: 7
      add :end_lng, :decimal, precision: 10, scale: 7
      add :end_address, :string
      add :status, :string, null: false, default: "pending"
      add :price, :decimal, precision: 10, scale: 2
      add :estimated_price, :decimal, precision: 10, scale: 2
      add :distance, :decimal, precision: 10, scale: 2
      add :duration, :integer
      add :payment_method, :string
      add :vehicle_type, :string, default: "standard"
      add :cancelled_by, :string
      add :cancellation_reason, :string

      timestamps()
    end

    create index(:rides, [:rider_id])
    create index(:rides, [:driver_id])
    create index(:rides, [:status])
    create index(:rides, [:rider_id, :status])
    create index(:rides, [:driver_id, :status])
  end
end
