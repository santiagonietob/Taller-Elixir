defmodule Main do
  @moduledoc """
  Conversión de temperaturas: Celsius → Fahrenheit y Kelvin.
  """

  def main() do
    convertir_temperatura()
  end

  def convertir_temperatura() do
    # 1. Pedir nombre
    nombre = Util.input("Ingrese su nombre:", :string)

    # 2. Pedir temperatura en °C
    celsius = Util.input("Ingrese la temperatura en °C:", :float)

    # 3. Conversión
    fahrenheit = (celsius * 9 / 5) + 32
    kelvin = celsius + 273.15

    # 4. Formato con 1 decimal
    f_str = :io_lib.format("~.1f", [fahrenheit]) |> List.to_string()
    k_str = :io_lib.format("~.1f", [kelvin]) |> List.to_string()

    # 5. Mostrar resultados
    Util.show_message(
      "#{nombre}, la temperatura es:\n- #{f_str} °F\n- #{k_str} K"
    )
  end
end

Main.main()
