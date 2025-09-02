defmodule Main do
  @moduledoc """
  Main module for handling user input and displaying messages.
  """
  def main() do
    pedir_nombre()
    calcular_rendimiento()
  end


  def pedir_nombre() do
    "Ingrese su nombre:"
    |> Util.input(:string)
  end


  def calcular_rendimiento() do
    distancia = Util.input("Ingrese la distancia recorrida en kilómetros (puede ser decimal):", :float)
    combustible = Util.input("Ingrese la cantidad de combustible en litros (puede ser decimal):", :float)
    rendimiento = distancia / combustible
    rendimiento_str = :io_lib.format("~.2f", [rendimiento]) |> List.to_string()
    Util.show_message("El rendimiento es: #{rendimiento_str} km/l")
  end

end

Main.main()
