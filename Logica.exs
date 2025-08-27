Code.require_file("util.ex", __DIR__)

defmodule Logica do
  def eco do
    mensaje = Util.ingresar("Ingrese un mensaje:", :texto)
    mensaje
    |> String.upcase()
    |> Util.mostrar_mensaje()
  end

  def longitud do
    palabra = Util.ingresar("Ingrese una palabra:", :texto)
    palabra
    |> String.length()
    |> Integer.to_string()
    |> Util.mostrar_mensaje()
  end

  def salario do
    nombre = Util.ingresar("Ingrese el nombre del empleado:", :texto)
    horas = Util.ingresar("Ingrese las horas trabajadas:", :entero)
    valor_hora = Util.ingresar("Ingrese el valor por hora:", :real)

    {salario_base, extras} =
      if horas > 160 do
        horas_extra = horas - 160
        salario_base = 160 * valor_hora
        extras = horas_extra * valor_hora * 1.25
        {salario_base, extras}
      else
        {horas * valor_hora, 0}
      end

    total = salario_base + extras

    "Empleado #{nombre}, su salario neto es: $#{Float.round(total, 2)}"
    |> Util.mostrar_mensaje()
  end
end

case System.argv() do
  ["eco"] -> Logica.eco()
  ["longitud"] -> Logica.longitud()
  ["salario"] -> Logica.salario()
  _ -> IO.puts("Uso: elixir logica.exs [eco | longitud | salario]")
end
