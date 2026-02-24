
defmodule Util do
  @moduledoc """
Módulo con funciones que se reutilizan
- autor: Samuel Meneses.
- fecha: 17/02/2026
- licencia: GNU GPL v3
"""
  def mostrar_mensaje(mensaje) do
    mensaje
    |> IO.puts()
  end



 def ingresar(mensaje, :texto) do
mensaje
|> IO.gets()
|> String.trim()
end


def ingresar(mensaje, :entero) do
try do
mensaje
|> ingresar(:texto)
|> String.to_integer()
rescue
ArgumentError ->
"Error, se espera que ingrese un número entero\n"
|> mostrar_error()
mensaje
|> ingresar(:entero)
end
end


def ingresar(mensaje, :entero) do
  ingresar(mensaje, &String.to_integer/1, :entero)
end

def ingresar(mensaje, :real) do
  ingresar(mensaje, &String.to_float/1, :real)
end


defp ingresar(mensaje, parser, tipo_dato) do
  try do
    mensaje
    |> ingresar(:texto)
    |> parser.()
  rescue
    ArgumentError ->
      "Error, se espera que ingrese un número #{tipo_dato}\n"
      |> mostrar_error()

      mensaje
      |> ingresar(parser, tipo_dato)
  end
end


def mostrar_error(mensaje) do
IO.puts(:standard_error, mensaje)
end




end
