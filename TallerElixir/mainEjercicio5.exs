defmodule Main do
  @moduledoc """
  Registro de vehículos en un peaje y cálculo de la tarifa.
  """

  def main() do
    registrar_vehiculo()
  end

  def registrar_vehiculo() do
    # 1. Ingresar placa
    placa = Util.input("Ingrese la placa del vehículo:", :string)

    # 2. Ingresar tipo
    tipo = Util.input("Ingrese el tipo de vehículo (Carro, Moto, Camión):", :string)

    # 3. Ingresar peso
    peso = Util.input("Ingrese el peso del vehículo en toneladas:", :float)

    # 4. Asignar tarifa
    tarifa =
      case String.downcase(tipo) do
        "carro" -> 10000
        "moto" -> 5000
        "camión" -> 20000 + (max(peso - 1, 0) * 2000)
        "camion" -> 20000 + (max(peso - 1, 0) * 2000) # por si no ponen tilde
        _ -> 0
      end

    # 5. Crear tupla
    registro = {placa, tipo, tarifa}

    # 6. Convertir a string siempre como entero (sin decimales)
    tarifa_str =
      tarifa
      |> round()
      |> Integer.to_string()

    Util.show_message("Vehículo #{placa} (#{tipo}) debe pagar $#{tarifa_str}")

    registro
  end
end

Main.main()
