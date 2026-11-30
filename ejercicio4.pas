
// ejercicio 4  poo

    // COPIAR AQUI LA CABECERA
     function Ascendente: Boolean;
// COPIAR AQUI EL EJERCICIO POO

function NumeroNatural.Ascendente: Boolean;
var
  n, a, b: Integer;
begin
  n := Valor;
  b := n mod 10;
  n := n div 10;
  Result := True;

  while n > 0 do
  begin
    a := n mod 10;

    if a >= b then
      Result := False;

    b := a;
    n := n div 10;
  end;
end;



//llamada del ejercicio 4

         // COPIAR AQUI LA LLAMADA


  if Numero.Ascendente then
    Edit2.Text := 'SI'
  else
    Edit2.Text := 'NO';












    
