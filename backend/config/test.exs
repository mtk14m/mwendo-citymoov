import Config

config :citymoov, Citymoov.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "citymoov_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: 10

config :citymoov, CitymoovWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  server: false

config :citymoov, CitymoovWeb.Auth.Guardian,
  secret_key: "test_secret_key_for_testing_only"

config :logger, level: :warn
