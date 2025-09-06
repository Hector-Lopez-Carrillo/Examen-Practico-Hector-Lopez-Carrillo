program ParImpar;
uses crt;
var
  numero: integer;
begin
  clrscr;
  writeln('Introduce un numero:');
  readln(numero);

  if numero mod 2 = 0 then
    writeln('El numero es PAR.')
  else
    writeln('El numero es IMPAR.');

  readln;
end.
