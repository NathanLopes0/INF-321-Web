defmodule Lasagna do

  def expected_minutes_in_oven() do
    40
  end

  def remaining_minutes_in_oven(minutos) do
    expected_minutes_in_oven() - minutos
  end

  def preparation_time_in_minutes(camadas) do
    camadas * 2
  end

  def total_time_in_minutes(camadas, minutos) do
    preparation_time_in_minutes(camadas) + expected_minutes_in_oven() - remaining_minutes_in_oven(minutos)
  end

  def alarm() do
    "Ding!"
  end
end
