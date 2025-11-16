defmodule CitymoovWeb.Auth.Pipeline do
  use Guardian.Plug.Pipeline,
    otp_app: :citymoov,
    module: CitymoovWeb.Auth.Guardian

  plug Guardian.Plug.VerifyHeader, realm: "Bearer"
  plug Guardian.Plug.EnsureAuthenticated
  plug Guardian.Plug.LoadResource
end
