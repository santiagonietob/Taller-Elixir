defmodule Main do
  @moduledoc """
  Sistema de control de inventario para una librería.
  """

  def main() do
    registrar_libro()
  end

  def registrar_libro() do
    # Pedir datos
    titulo = Util.input("Ingrese el título del libro:", :string)
    cantidad = Util.input("Ingrese la cantidad de unidades disponibles:", :integer)
    precio = Util.input("Ingrese el precio unitario:", :float)

    # Calcular valor total
    total = cantidad * precio

    # Dar formato al valor total con separadores y dos decimales
    total_str = :io_lib.format("~.2f", [total]) |> List.to_string()

    # Mostrar resultado
    Util.show_message(
      "El libro \"#{titulo}\" tiene #{cantidad} unidades, con un valor total de $#{total_str}"
    )
  end
end

Main.main()
