defmodule Main do
  @moduledoc """
  Cálculo del costo de envío de un paquete usando if, cond y case.
  """

  def main() do
    calcular_envio()
  end

  def calcular_envio() do
    # 1. Nombre del cliente
    cliente = Util.input("Ingrese el nombre del cliente:", :string)

    # 2. Peso del paquete
    peso = Util.input("Ingrese el peso del paquete en kg:", :float)

    # 3. Tipo de envío
    tipo = Util.input("Ingrese el tipo de envío (Económico, Express, Internacional):", :string)

    # 4. Cálculo del costo usando case con pattern matching
    costo_total =
      case String.downcase(tipo) do
        "económico" ->
          5000 * peso

        "economico" -> # por si no ponen tilde
          5000 * peso

        "express" ->
          8000 * peso

        "internacional" ->
          # Usamos cond dentro del case
          cond do
            peso <= 5 -> 15000 * peso
            true -> 12000 * peso
          end

        _ ->
          # if para validar tipo inválido
          if true do
            0
          end
      end

    # 5. Crear tupla de salida
    resultado = {cliente, peso, tipo, costo_total}

    # 6. Mostrar en pantalla
    costo_str =
      costo_total
      |> round()
      |> Integer.to_string()

    Util.show_message(
      "Cliente #{cliente}, el envío de tipo #{tipo} con peso #{peso} kg cuesta $#{costo_str}"
    )

    resultado
  end
end

Main.main()
