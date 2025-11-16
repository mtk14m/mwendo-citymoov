defmodule Citymoov.Repo.Migrations.CreatePayments do
  use Ecto.Migration

  def change do
    create table(:payments) do
      add :ride_id, references(:rides, on_delete: :nothing), null: false
      add :user_id, references(:users, on_delete: :nothing), null: false
      add :amount, :decimal, precision: 10, scale: 2, null: false
      add :method, :string, null: false
      add :status, :string, null: false, default: "pending"
      add :transaction_id, :string
      add :flutterwave_ref, :string
      add :currency, :string, default: "XOF"

      timestamps()
    end

    create index(:payments, [:ride_id])
    create index(:payments, [:user_id])
    create index(:payments, [:status])
    create index(:payments, [:flutterwave_ref])
  end
end
