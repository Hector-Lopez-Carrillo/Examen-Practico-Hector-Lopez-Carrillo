program ContarVocalesConsonantes;
uses crt;
var
  cadena: string;
  i, vocales, consonantes: integer;
  c: char;
begin
  clrscr;
  vocales := 0;
  consonantes := 0;
  writeln('Introduce una cadena:');
  readln(cadena);

  for i := 1 to length(cadena) do
  begin
    c := cadena[i];
    if c in ['a','e','i','o','u','A','E','I','O','U'] then
      vocales := vocales + 1
    else if c in ['a'..'z','A'..'Z'] then
      consonantes := consonantes + 1;
  end;

  writeln('Vocales: ', vocales);
  writeln('Consonantes: ', consonantes);
  readln;
end.
