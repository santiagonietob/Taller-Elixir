defmodule Util do
  @moduledoc """
  Utility module for displaying messages using Java dialogs.
  """
   def show_message(message) do
    System.cmd("java", ["-cp", ".", "Mensaje", message])
    :ok
  end

  def input(message, :string) do
    {result, _} = System.cmd("java", ["-cp", ".", "Mensaje", "input", message])
    String.trim(result)
  end


def input(message, :integer) do
  value =
    message
    |> Util.input(:string)
    |> String.trim()

  case Integer.parse(value) do
    {num, ""} ->
      num

    _ ->
      show_message("Inválido, por favor ingrese un número entero válido.")
      input(message, :integer)
  end
end

def input(message, :float) do
  value =
    message
    |> Util.input(:string)
    |> String.trim()

  cond do
    # Es float válido
    match?({_, ""}, Float.parse(value)) ->
      {num, ""} = Float.parse(value)
      num

    # Es entero válido → lo convertimos a float
    match?({_, ""}, Integer.parse(value)) ->
      {num, ""} = Integer.parse(value)
      num * 1.0

    # No es válido
    true ->
      show_message("Inválido, por favor ingrese un número válido (entero o flotante).")
      input(message, :float)
  end
end



end
