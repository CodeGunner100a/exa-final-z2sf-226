
// ejercicio 2

{ ---------------------- EJERCICIO DE CADENAS ---------------------- }

  function Ejercicio2(cad: String): String;
var
  i: Integer;
  salida: String;
begin
  salida := '';

  for i := 1 to Length(cad) do
    salida := salida + UpCase(cad[i]);

  Result := salida;
end;


//llamada del ejercicio 2
  //LLAMADA DE CADENAS AQUI
      Edit3.Text := Ejercicio2(cad);
