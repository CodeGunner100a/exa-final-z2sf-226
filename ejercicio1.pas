{ EJERCICIO 1 COPIAR ABAJO }


{ EJERCICIO 1 COPIAR ABAJO }


function Ejercicio1(n: Integer): String;
var
  i, num, mayor, suma, cant: Integer;
  prom: Real;
begin
  mayor := 0;
  suma := 0;
  cant := 0;

  for i := 1 to n do
  begin
    num := StrToInt(InputBox('Ejercicio 1',
           'Ingrese numero ' + IntToStr(i), ''));

    if (num > 50) and (num < 100) then
    begin
      if num > mayor then
        mayor := num;

      suma := suma + num;
      cant := cant + 1;
    end;
  end;

  if cant > 0 then
  begin
    prom := suma / cant;

    Result := 'Mayor = ' + IntToStr(mayor) +
              ' Promedio = ' + FloatToStr(prom);
  end
  else
    Result := 'No hay numeros en el rango';
end;



  { LLAMADA 1 COPIAR ABAJO }
      Edit2.Text := Ejercicio1(n);






      
