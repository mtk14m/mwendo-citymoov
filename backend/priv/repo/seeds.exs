# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Citymoov.Repo.insert!(%Citymoov.SomeSchema{})

alias Citymoov.Accounts

# Create admin root user
case Accounts.get_user_by_email("admin@citymoov.com") do
  nil ->
    case Accounts.create_user(%{
      phone: "+2250000000000",
      email: "admin@citymoov.com",
      password: "admin123", # Mot de passe par défaut - À CHANGER EN PRODUCTION
      first_name: "Admin",
      last_name: "CityMoov",
      role: :admin,
      status: :active,
      phone_verified: true
    }) do
      {:ok, user} ->
        IO.puts("✅ Compte admin créé avec succès!")
        IO.puts("   Email: #{user.email}")
        IO.puts("   Mot de passe: admin123")
        IO.puts("   ⚠️  ATTENTION: Changez ce mot de passe en production!")

      {:error, changeset} ->
        IO.puts("❌ Erreur lors de la création du compte admin:")
        IO.inspect(changeset.errors)
    end

  existing_user ->
    IO.puts("ℹ️  Le compte admin existe déjà (email: #{existing_user.email})")
end
