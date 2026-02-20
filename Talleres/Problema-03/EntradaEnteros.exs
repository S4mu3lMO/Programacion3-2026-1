defmodule EntradaEnteros do
  def main do
    valor_total = "Ingrese valor total de la factura: "
    |> Util.ingresar_entero(:entero)

    valor_entregado = "Ingrese el valor entregado para el pago: "
    |> Util.ingresar_entero(:entero)

    Util.calcular_devuelta(valor_entregado, valor_total)
    |> generar_mensaje()
    |> Util.mostrar_mensaje()
  end

  defp generar_mensaje(devuelta) do
"El valor de devuelta es $ #{devuelta}"
end
end
EntradaEnteros.main()
