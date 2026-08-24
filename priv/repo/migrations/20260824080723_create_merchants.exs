defmodule PayX.Repo.Migrations.CreateMerchants do
  use Ecto.Migration

  def change do
    create table(:merchants) do
      add :name, :string
      add :api_key, :string
      add :status, :string
      add :kyc_status, :string
      add :daily_limit, :decimal
      add :monthly_limit, :decimal

      timestamps(type: :utc_datetime)
    end
  end
end
