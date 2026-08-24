defmodule PayX.Repo do
  use Ecto.Repo,
    otp_app: :pay_x,
    adapter: Ecto.Adapters.SQLite3
end
