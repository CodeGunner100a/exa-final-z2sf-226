
// ejercicio 2

{ ---------------------- EJERCICIO DE CADENAS ---------------------- }

function Ejercicio5(cad: String): String;
var
  i, j, cc: Integer;
  palabra, invertida, salida: String;
begin
  salida := '';
  palabra := '';
  cc := 0;

  cad := cad + ' ';

  for i := 1 to Length(cad) do
  begin
    if cad[i] <> ' ' then
      palabra := palabra + cad[i]
    else
    begin
      invertida := '';

      for j := Length(palabra) downto 1 do
        invertida := invertida + palabra[j];

      if (Length(palabra) > 1) and (palabra = invertida) then
        cc := cc + 1;

      salida := salida + invertida + ' ';
      palabra := '';
    end;
  end;

  Result := Trim(salida) + #13#10 +
    'Cant. palabras capicuas = ' + IntToStr(cc);
end;


 { COPIAR ABAJO LA LLAMADA DEL EJERCICIO DE CADENAS }

  Edit2.Text := Ejercicio5(cad);
