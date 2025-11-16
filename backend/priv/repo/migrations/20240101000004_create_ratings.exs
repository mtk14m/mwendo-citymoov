defmodule Citymoov.Repo.Migrations.CreateRatings do
  use Ecto.Migration

  def change do
    create table(:ratings) do
      add :ride_id, references(:rides, on_delete: :nothing), null: false
      add :user_id, references(:users, on_delete: :nothing), null: false
      add :score, :integer, null: false
      add :comment, :text
      add :rated_by, :string, null: false

      timestamps()
    end

    create index(:ratings, [:ride_id])
    create index(:ratings, [:user_id])
    create unique_index(:ratings, [:ride_id, :rated_by])
  end
end
