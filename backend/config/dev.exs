import Config

# Use DATABASE_URL if available (Docker), otherwise use defaults
database_url = System.get_env("DATABASE_URL")

if database_url do
  config :citymoov, Citymoov.Repo,
    url: database_url,
    show_sensitive_data_on_connection_error: true,
    pool_size: 10
else
  config :citymoov, Citymoov.Repo,
    username: "citymoov",
    password: "citymoov_dev",
    hostname: System.get_env("DB_HOST", "localhost"),
    database: System.get_env("DB_NAME", "citymoov_dev"),
    show_sensitive_data_on_connection_error: true,
    pool_size: 10
end

# Get IP from environment or default to 0.0.0.0 for Docker
endpoint_ip = case System.get_env("PHX_SERVER_IP") do
  nil -> {0, 0, 0, 0}
  ip_string ->
    case ip_string |> String.split(".") |> Enum.map(&String.to_integer/1) do
      [a, b, c, d] -> {a, b, c, d}
      _ -> {0, 0, 0, 0}
    end
end

config :citymoov, CitymoovWeb.Endpoint,
  http: [ip: endpoint_ip, port: 4000],
  check_origin: false,
  code_reloader: false, # Disable in Docker
  debug_errors: true,
  secret_key_base: System.get_env("SECRET_KEY_BASE") || "dev_secret_key_base_replace_in_production",
  watchers: [] # Disable watchers in Docker

config :citymoov, CitymoovWeb.Endpoint,
  live_reload: [
    patterns: [
      ~r"priv/static/.*(js|css|png|jpeg|jpg|gif|svg)$",
      ~r"priv/gettext/.*(po)$",
      ~r"lib/citymoov_web/(live|views|components)/.*(ex|heex)$",
      ~r"lib/citymoov_web/templates/.*(eex)$"
    ]
  ]

config :logger, :console, format: "[$level] $message\n"
config :phoenix, :stacktrace_depth, 20
config :phoenix, :plug_init_mode, :runtime
