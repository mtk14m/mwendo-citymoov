import Config

# config/runtime.exs is executed for all environments, including
# during compilation. See config/runtime.exs for more information.

# Use DATABASE_URL if available, otherwise use individual settings
database_url = System.get_env("DATABASE_URL")

if database_url do
  config :citymoov, Citymoov.Repo,
    url: database_url,
    pool_size: String.to_integer(System.get_env("POOL_SIZE", "10"))
else
  config :citymoov, Citymoov.Repo,
    username: System.get_env("DB_USER", "citymoov"),
    password: System.get_env("DB_PASSWORD", "citymoov_dev"),
    hostname: System.get_env("DB_HOST", "localhost"),
    database: System.get_env("DB_NAME", "citymoov_prod"),
    pool_size: String.to_integer(System.get_env("POOL_SIZE", "10"))
end

config :citymoov, CitymoovWeb.Endpoint,
  url: [host: System.get_env("PHX_HOST", "localhost"), port: 4000],
  http: [
    ip: {0, 0, 0, 0, 0, 0, 0, 0},
    port: String.to_integer(System.get_env("PORT", "4000"))
  ],
  secret_key_base: System.get_env("SECRET_KEY_BASE"),
  live_view: [signing_salt: System.get_env("LV_SALT", "citymoov_live_view")]

config :citymoov, CitymoovWeb.Auth.Guardian,
  issuer: "citymoov",
  secret_key: System.get_env("SECRET_KEY_BASE") || "dev_secret_key_base_replace_in_production"

config :citymoov, :redis,
  host: System.get_env("REDIS_HOST", "localhost"),
  port: String.to_integer(System.get_env("REDIS_PORT", "6379"))

config :citymoov, :flutterwave,
  secret_key: System.get_env("FLUTTERWAVE_SECRET_KEY"),
  public_key: System.get_env("FLUTTERWAVE_PUBLIC_KEY")

config :citymoov, :twilio,
  account_sid: System.get_env("TWILIO_ACCOUNT_SID"),
  auth_token: System.get_env("TWILIO_AUTH_TOKEN"),
  phone_number: System.get_env("TWILIO_PHONE_NUMBER")

config :citymoov, :firebase,
  server_key: System.get_env("FIREBASE_SERVER_KEY")

config :citymoov, :mapbox,
  access_token: System.get_env("MAPBOX_ACCESS_TOKEN")

# Configures the mailer
config :citymoov, Citymoov.Mailer,
  adapter: Swoosh.Adapters.SMTP,
  relay: "smtp.gmail.com",
  username: System.get_env("SMTP_USERNAME"),
  password: System.get_env("SMTP_PASSWORD"),
  ssl: true,
  tls: :if_available,
  auth: :always

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"
