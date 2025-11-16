defmodule Citymoov.Notifications do
  @moduledoc """
  Notifications service (SMS, Email, Push)
  """

  alias Citymoov.Notifications.{SMS, Email, Push}

  def send_otp(phone, code) do
    SMS.send(phone, "Votre code CityMoov est: #{code}. Valide 5 minutes.")
  end

  def notify_ride_accepted(ride, driver) do
    message = "Votre course a été acceptée par #{driver.first_name}. Arrivée estimée: 5 minutes."
    Push.send(ride.rider_id, "Course acceptée", message)
  end

  def notify_new_ride_request(ride, driver) do
    message = "Nouvelle course disponible à #{ride.start_address}"
    Push.send(driver.id, "Nouvelle course", message)
  end

  def notify_ride_started(ride) do
    message = "Votre conducteur a commencé la course."
    Push.send(ride.rider_id, "Course en cours", message)
  end

  def notify_ride_completed(ride) do
    message = "Votre course est terminée. Merci d'avoir utilisé CityMoov!"
    Push.send(ride.rider_id, "Course terminée", message)
  end
end
