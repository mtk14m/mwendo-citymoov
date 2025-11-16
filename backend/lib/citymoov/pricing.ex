defmodule Citymoov.Pricing do
  @moduledoc """
  Pricing calculation
  """

  alias Citymoov.Geolocation

  @base_fare 500 # XOF
  @per_km_rate 300 # XOF per km
  @per_minute_rate 50 # XOF per minute
  @vehicle_multipliers %{
    standard: 1.0,
    premium: 1.5,
    xl: 1.8
  }

  def calculate_price(%{"start_lat" => start_lat, "start_lng" => start_lng, "end_lat" => end_lat, "end_lng" => end_lng, "vehicle_type" => vehicle_type}) do
    distance = Geolocation.calculate_distance(
      {String.to_float(start_lat), String.to_float(start_lng)},
      {String.to_float(end_lat), String.to_float(end_lng)}
    )

    # Estimate duration (assuming average speed of 30 km/h)
    duration_minutes = (distance / 30) * 60

    base_price = @base_fare + (distance * @per_km_rate) + (duration_minutes * @per_minute_rate)
    multiplier = Map.get(@vehicle_multipliers, String.to_existing_atom(vehicle_type), 1.0)

    Decimal.new(base_price * multiplier)
    |> Decimal.round(0)
  end

  def calculate_price(_), do: Decimal.new(@base_fare)
end
