defmodule Citymoov.Notifications.Email do
  @moduledoc """
  Email notifications
  """

  def send(to, subject, body) do
    # Implementation with Swoosh
    # Citymoov.Mailer.deliver(...)
    {:ok, :sent}
  end
end
