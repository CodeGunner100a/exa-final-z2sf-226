
{ EJERCICIO 3COPIAR ABAJO }

   function Factorial(x: Integer): Real;
var
  i: Integer;
  f: Real;
begin
  f := 1;

  for i := 1 to x do
    f := f * i;

  Result := f;
end;

function Ejercicio3(n: Integer): Real;
var
  a, b, fib, den, i: Integer;
  suma, term: Real;
  sw: Boolean;
begin
  a := 1;
  b := 4;
  den := 3;
  suma := 0;
  sw := True;

  for i := 1 to n do
  begin
    fib := a;

    term := (fib * den) / Factorial(i);

    if sw = True then
    begin
      suma := suma + term;
      sw := False;
    end
    else
    begin
      suma := suma - term;
      sw := True;
    end;

    a := b;
    b := fib + b;

    den := den + 3;
  end;

  Result := suma;
end;



{ LLAMADA 3  COPIAR ABAJO }
            { LLAMADA 3 COPIAR ABAJO }

  Edit2.Text := FloatToStr(Ejercicio3(n));
