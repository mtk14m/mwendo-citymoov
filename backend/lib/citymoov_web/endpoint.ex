defmodule CitymoovWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :citymoov

  socket "/socket", CitymoovWeb.UserSocket,
    websocket: true,
    longpoll: false

  socket "/live", Phoenix.LiveView.Socket

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session,
    store: :cookie,
    key: "_citymoov_key",
    signing_salt: "citymoov_signing"

  plug CitymoovWeb.Router
end
