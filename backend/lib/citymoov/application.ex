defmodule Citymoov.Application do
  @moduledoc false
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      CitymoovWeb.Telemetry,
      Citymoov.Repo,
      {Phoenix.PubSub, name: Citymoov.PubSub},
      {Finch, name: Citymoov.Finch},
      CitymoovWeb.Endpoint,
      {Redix, host: Application.get_env(:citymoov, :redis)[:host], port: Application.get_env(:citymoov, :redis)[:port], name: :redix}
    ]

    opts = [strategy: :one_for_one, name: Citymoov.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    CitymoovWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
