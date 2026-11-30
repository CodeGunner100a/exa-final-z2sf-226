
// ejercicio 3 (usar la carpeta "1 BASE EXAMEN NumYSeries CODE")

function Ejercicioserie(n: Integer): Real;
var
  i, a, b, den, ant, aux: Integer;
  suma, term: Real;
  sw: Boolean;
begin
  a := 3;
  b := 7;
  den := 1;
  ant := 5;
  suma := 0;
  sw := True;

  for i := 1 to n do
  begin
    term := Sqrt(a * a + b) / den;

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

    a := a + 1;
    b := b + 2;

    aux := den;
    den := ant;
    ant := aux + ant;
  end;

  Result := suma;
end;



//llamada del ejercicio 3

    Edit2.Text := FloatToStr(Ejercicioserie(n));
