{ EJERCICIO 1 COPIAR ABAJO }


function EsPrimo(x: Integer): Boolean;
var
  i: Integer;
begin
  Result := True;

  if x < 2 then
    Result := False
  else
  begin
    for i := 2 to x - 1 do
      if x mod i = 0 then
        Result := False;
  end;
end;

// Verificar si todos los digitos son primos

function DigitosPrimos(n: Integer): Boolean;
var
  dig: Integer;
begin
  Result := n > 0;

  while n > 0 do
  begin
    dig := n mod 10;

    if EsPrimo(dig) = False then
      Result := False;

    n := n div 10;
  end;
end;

// Verificar si un numero es capicua

function EsCapicua(n: Integer): Boolean;
var
  aux, inv, dig: Integer;
begin
  aux := n;
  inv := 0;

  while aux > 0 do
  begin
    dig := aux mod 10;
    inv := inv * 10 + dig;
    aux := aux div 10;
  end;

  Result := (n = inv);
end;

// Funcion principal

function Ejercicio1(n: Integer): String;
var
  i, num: Integer;
  res: String;
begin
  res := '';

  for i := 1 to n do
  begin
    num := StrToInt(InputBox('Ejercicio 1',
           'Ingrese numero ' + IntToStr(i), ''));

    if DigitosPrimos(num) = True then
      res := res + IntToStr(num) + ': Digitos primos = Si'
    else
      res := res + IntToStr(num) + ': Digitos primos = No';

    if EsCapicua(num) = True then
      res := res + ', Capicua = Si'
    else
      res := res + ', Capicua = No';

    res := res + ' | ';
  end;

  Result := res;
end;





  { LLAMADA 1 COPIAR ABAJO }
      Edit2.Text := Ejercicio1(n);
