defmodule PayX.Merchants.Merchant do
  use Ecto.Schema
  import Ecto.Changeset

  schema "merchants" do
    field :name, :string
    field :api_key, :string
    field :status, :string
    field :kyc_status, :string
    field :daily_limit, :decimal
    field :monthly_limit, :decimal

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(merchant, attrs) do
    merchant
    |> cast(attrs, [:name, :api_key, :status, :kyc_status, :daily_limit, :monthly_limit])
    |> validate_required([:name, :api_key, :status, :kyc_status, :daily_limit, :monthly_limit])
  end
end
