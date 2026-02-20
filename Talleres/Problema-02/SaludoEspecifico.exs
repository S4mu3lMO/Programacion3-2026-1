defmodule EntradaDatos do
  def main do
    "Ingresar nombre del empleado: "
    |> Util.ingresar_vista(:texto)
    |> generar_mensaje()
    |> Util.mostrar_mensaje_vista()
  end

  defp generar_mensaje(nombre) do
    "Bienvenido #{nombre} a la empresa Once Ltda"
  end
end
EntradaDatos.main()
