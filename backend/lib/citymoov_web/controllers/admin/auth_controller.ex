defmodule CitymoovWeb.Admin.AuthController do
  use CitymoovWeb, :controller

  alias Citymoov.Accounts
  alias CitymoovWeb.Auth.Guardian

  def login(conn, %{"email" => email, "password" => password}) do
    require Logger
    
    Logger.info("Login attempt for email: #{email}")
    
    case Accounts.get_user_by_email(email) do
      nil ->
        Logger.warning("User not found for email: #{email}")
        conn
        |> put_status(:unauthorized)
        |> json(%{error: "Email ou mot de passe incorrect"})

      user ->
        Logger.info("User found: #{user.email}, role: #{user.role}, status: #{user.status}, has_password_hash: #{!!user.password_hash}")
        
        # Vérifier que l'utilisateur est un admin
        unless user.role == :admin do
          Logger.warning("Login attempt by non-admin user: #{user.email}, role: #{user.role}")
          conn
          |> put_status(:forbidden)
          |> json(%{error: "Accès refusé. Seuls les administrateurs peuvent se connecter."})
        else
          # Vérifier le mot de passe
          password_valid = verify_password(user, password)
          Logger.info("Password verification result: #{password_valid}")
          
          case password_valid do
            true ->
              # Vérifier que le compte est actif
              unless user.status == :active do
                Logger.warning("Login attempt for inactive admin account: #{user.email}")
                conn
                |> put_status(:forbidden)
                |> json(%{error: "Votre compte est désactivé. Contactez un administrateur."})
              else
                {:ok, token, _claims} = Guardian.encode_and_sign(user)
                Logger.info("Login successful for admin: #{user.email}")
                json(conn, %{token: token, user: %{id: user.id, email: user.email, role: user.role}})
              end

            false ->
              Logger.warning("Invalid password for admin: #{user.email}")
              conn
              |> put_status(:unauthorized)
              |> json(%{error: "Email ou mot de passe incorrect"})
          end
        end
    end
  end

  def login(conn, _params) do
    conn
    |> put_status(:bad_request)
    |> json(%{error: "Email et mot de passe requis"})
  end

  # Fonction pour vérifier le mot de passe avec bcrypt
  defp verify_password(user, password) do
    Citymoov.Accounts.verify_password(user, password)
  end
end
