{ EJERCICIO 1 COPIAR ABAJO }


{ ---------------------- EJERCICIO DE CADENAS ---------------------- }

    function Ejercicio1a(cad: String): String;
var
  i, n, ci: Integer;
  palabra, salida: String;
begin
  palabra := '';
  salida := '';
  ci := 0;

  cad := cad + ' ';

  for i := 1 to Length(cad) do
  begin
    if (cad[i] <> ' ') and (cad[i] <> ',') then
      palabra := palabra + cad[i]
    else
    begin
      if palabra <> '' then
      begin
        n := Length(palabra);


        if n mod 2 = 1 then
          ci := ci + 1;


        if UpCase(palabra[1]) in ['A', 'E', 'I', 'O', 'U'] then
          salida := salida + palabra + ' = ' +
            IntToStr(n) + ' letras' + #13#10;

        palabra := '';
      end;
    end;
  end;

  Result := 'Cantidad de palabras impares = ' +
    IntToStr(ci) + #13#10 + #13#10 +
    'Palabras que comienzan con vocal:' + #13#10 + salida;
end;



  { LLAMADA 1 COPIAR ABAJO }
    ShowMessage(Ejercicio1a(cad));






      
