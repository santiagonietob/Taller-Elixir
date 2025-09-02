defmodule Main do
  @moduledoc """
  Cálculo del salario total de un empleado con horas extras.
  """

  def main() do
    calcular_salario()
  end

  def calcular_salario() do
    # 1. Pedir nombre
    nombre = Util.input("Ingrese el nombre del empleado:", :string)

    # 2. Pedir salario base
    salario_base = Util.input("Ingrese el salario base:", :float)

    # 3. Pedir horas extras
    horas_extras = Util.input("Ingrese las horas extras trabajadas:", :integer)

    # 4. Cálculo
    valor_hora_normal = salario_base / 160   # suponiendo jornada de 160 horas al mes
    valor_hora_extra = valor_hora_normal * 1.5
    pago_extras = horas_extras * valor_hora_extra
    salario_total = salario_base + pago_extras

    # 5. Redondear y convertir a string
    salario_total_redondeado = Float.round(salario_total, 0) |> trunc() |> Integer.to_string()

    # Mostrar resultado
    Util.show_message("El salario total de #{nombre} es de $#{salario_total_redondeado}")
  end
end

Main.main()
