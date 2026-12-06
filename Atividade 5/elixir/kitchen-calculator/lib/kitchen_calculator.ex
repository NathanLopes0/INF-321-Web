defmodule KitchenCalculator do
  def get_volume(volume_pair) do
    elem(volume_pair, 1)
  end

  def to_milliliter2(:cup) do
    240
  end

  def to_milliliter2(:fluid_ounce) do
    30
  end

  def to_milliliter2(:teaspoon) do
    5
  end

  def to_milliliter2(:tablespoon) do
    15
  end

  def to_milliliter2(:milliliter) do
    1
  end

  def to_milliliter(volume_pair) do
    volume_total = to_milliliter2(elem(volume_pair,0)) * get_volume(volume_pair)
    {elem(volume_pair,0), volume_total}
    
  end


  def from_milliliter(volume_pair, unit) do

    total_volume = to_milliliter(volume_pair)
    dividir_por = to_milliliter(unit)

    {unit, total_volume/dividir_por}
    
  end

  def convert(volume_pair, unit) do
    total_volume = to_milliliter(volume_pair)
    dividir_por = to_milliliter(unit)

    {unit, total_volume/dividir_por}
  end



  
end
