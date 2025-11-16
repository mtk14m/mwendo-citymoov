defmodule Citymoov.Repo do
  use Ecto.Repo,
    otp_app: :citymoov,
    adapter: Ecto.Adapters.Postgres
end
