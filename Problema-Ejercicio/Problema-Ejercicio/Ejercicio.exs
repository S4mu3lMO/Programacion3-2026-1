defmodule Ejercicio do
  def main do
    nombre_usuario =
      "Ingrese el nombre del usuario: "
      |> Util.ingresar(:texto)

      edad_usuario =
      "Ingrese la edad del usuario: "
      |> Util.ingresar(:entero)

      credenciales_validas =
        "Es validas las credenciales del usuario? (true/false): "
      |> Util.ingresar(:booleano)


      numero_intentos_fallidos =
        "Ingrese el número de intentos fallidos: "
      |> Util.ingresar(:entero)

      credencial= verificar_credenciales(credenciales_validas)

      edad = verficar_edad(edad_usuario)

      intentos = verificar_intentos_fallidos(numero_intentos_fallidos)

      validador = validar_usuario(credencial, edad, intentos)

      generar_mensaje(nombre_usuario, validador)
      |> Util.mostrar_mensaje()

    end

  defp verificar_credenciales(credenciales_validas) do
    if credenciales_validas do
      {:ok, "Credenciales válidas"}
    else
      {:error, "Credenciales inválidas"}
    end
    end

    defp verficar_edad(edad_usuario) do
      if edad_usuario >= 18 do
        {:ok, "Mayor de edad"}
      else
        {:error, "Menor de edad"}
      end
    end

    defp verificar_intentos_fallidos(numero_intentos_fallidos) do
      if numero_intentos_fallidos <= 3 do
        {:ok, "Intentos válidos"}
      else
        {:error, "Intentos excedidos"}
      end
    end
    defp validar_usuario(credencial, edad, intentos) do
      if credencial == {:ok, "Credenciales válidas"} and edad == {:ok, "Mayor de edad"} and intentos == {:ok, "Intentos válidos"} do
        {:ok, "Usuario válido"}
      else
        {:error, "Usuario inválido"}
      end
    end
    defp generar_mensaje(nombre_usuario, validador) do
  case validador do
    {:ok, "Usuario válido"} ->
      
      {:ok, "Acceso concedido. Bienvenido #{nombre_usuario}, tus credenciales son válidas."}

    {:error, "Usuario inválido"} ->

      mensaje = "Lo siento #{nombre_usuario}, tus credenciales son inválidas, eres menor de edad o has excedido el número de intentos fallidos."
      {:error, mensaje}
  end
end
end
