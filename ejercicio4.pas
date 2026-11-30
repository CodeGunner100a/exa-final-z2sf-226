
// ejercicio 4  poo

    // COPIAR AQUI LA CABECERA
    function Verificar: Boolean;
// COPIAR AQUI EL EJERCICIO POO

   function NumeroNatural.Verificar: Boolean;
var
  n, d, p: Integer;
begin
  n := Valor;
  p := 1;
  Result := True;

  while n > 0 do
  begin
    d := n mod 10;

    if (p mod 2 = 0) and (d mod 2 = 0) then
      Result := False;

    n := n div 10;
    p := p + 1;
  end;
end;

//llamada del ejercicio 4

         // COPIAR AQUI LA LLAMADA

  if Numero.Verificar then
    Edit2.Text := 'SI SON IMPARES'
  else
    Edit2.Text := 'NO SON IMPARES';
