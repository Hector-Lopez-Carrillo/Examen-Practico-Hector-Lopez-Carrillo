program Cronometro;
uses crt, sysutils;

var
  h, m, s: integer;
begin
  h := 0; m := 0; s := 0;
  writeln('Presiona Q para detener el cronometro.');

  repeat
    clrscr;
    writeln(Format('%.2d:%.2d:%.2d', [h, m, s]));
    sleep(1000);
    s := s + 1;
    if s = 60 then
    begin
      s := 0;
      m := m + 1;
    end;
    if m = 60 then
    begin
      m := 0;
      h := h + 1;
    end;
  until KeyPressed and (UpCase(ReadKey) = 'Q');
end.