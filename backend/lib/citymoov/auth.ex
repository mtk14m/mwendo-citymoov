defmodule Citymoov.Auth do
  @moduledoc """
  Authentication context
  """

  alias Citymoov.Accounts
  alias Citymoov.Repo
  alias Redix

  @otp_ttl 300 # 5 minutes

  def generate_otp(phone) do
    code = :rand.uniform(9000) + 1000 |> Integer.to_string()
    key = "otp:#{phone}"

    case Redix.command(:redix, ["SET", key, code, "EX", @otp_ttl]) do
      {:ok, "OK"} -> {:ok, code}
      error -> error
    end
  end

  def verify_otp(phone, code) do
    key = "otp:#{phone}"

    case Redix.command(:redix, ["GET", key]) do
      {:ok, stored_code} when stored_code == code ->
        Redix.command(:redix, ["DEL", key])
        user = Accounts.get_user_by_phone(phone) || create_user_from_phone(phone)
        Accounts.verify_phone(user)
        {:ok, user}
      {:ok, _} ->
        {:error, :invalid_code}
      {:ok, nil} ->
        {:error, :code_expired}
      error ->
        error
    end
  end

  defp create_user_from_phone(phone) do
    {:ok, user} = Accounts.create_user(%{phone: phone, role: :rider})
    user
  end
end
