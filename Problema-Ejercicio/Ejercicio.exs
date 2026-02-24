defmodule Ejercicio do
  def main do
    nombre_usuario =
      "Ingrese el nombre del usuario: "
      |> Util.ingresar_texto(:texto)

      edad_usuario =
      "Ingrese la edad del usuario: "
      |> Util.ingresar_entero(:entero)

      credenciales_validas =
        "Es validas las credenciales del usuario? (true/false): "
      |> Util.ingresar_texto(:texto)


      numero_intentos_fallidos =
        "Ingrese el número de intentos fallidos: "
      |> Util.ingresar_entero(:entero)

      credencial= verificar_credenciales(credenciales_validas)

      edad = verficar_edad(edad_usuario)

      intentos = verificar_intentos_fallidos(numero_intentos_fallidos)

      validador = validar_usuario(credencial, edad, intentos)

      generar_mensaje(nombre_usuario, validador)
      |> Util.mostrar_mensaje()

    end

  defp verificar_credenciales(credenciales_validas) do
    if credenciales_validas do
      :validas
    else
      :invalidas
    end
    end

    defp verficar_edad(edad_usuario) do
      if edad_usuario >= 18 do
        :mayor_de_edad
      else
        :menor_de_edad
      end
    end

    defp verificar_intentos_fallidos(numero_intentos_fallidos) do
      if numero_intentos_fallidos <= 3 do
        :intentos_validos
      else
        :intentos_excedidos
      end
    end
    defp validar_usuario(credencial, edad, intentos) do
      if credencial == :validas and edad == :mayor_de_edad and intentos == :intentos_validos do
        :usuario_valido
      else
        :usuario_invalido
      end
    end
    defp generar_mensaje(nombre_usuario, validador) do
      case validador do
        :usuario_valido -> "Bienvenido #{nombre_usuario}, tus credenciales son válidas, eres mayor de edad y no has excedido el número de intentos fallidos."
        :usuario_invalido -> "Lo siento #{nombre_usuario}, tus credenciales son inválidas, eres menor de edad o has excedido el número de intentos fallidos."
      end
    end

  end
