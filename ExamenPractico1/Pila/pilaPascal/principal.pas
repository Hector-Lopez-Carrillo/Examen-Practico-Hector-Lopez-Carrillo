program Pila;
uses crt;
const
  MAX = 100;
var
  stack: array[1..MAX] of integer;
  top, opcion, valor, i: integer;

procedure Push(x: integer);
begin
  if top = MAX then
    writeln('Pila llena')
  else
  begin
    top := top + 1;
    stack[top] := x;
  end;
end;

procedure Pop;
begin
  if top = 0 then
    writeln('Pila vacia')
  else
  begin
    writeln('Elemento eliminado: ', stack[top]);
    top := top - 1;
  end;
end;

procedure Mostrar;
begin
  if top = 0 then
    writeln('Pila vacia')
  else
  begin
    writeln('Contenido de la pila:');
    for i := top downto 1 do
      writeln(stack[i]);
  end;
end;

begin
  clrscr;
  top := 0;
  repeat
    writeln('MENU:');
    writeln('1. Push (apilar)');
    writeln('2. Pop (desapilar)');
    writeln('3. Mostrar');
    writeln('4. Salir');
    readln(opcion);

    case opcion of
      1: begin
           writeln('Ingrese valor:');
           readln(valor);
           Push(valor);
         end;
      2: Pop;
      3: Mostrar;
    end;
  until opcion = 4;
end.
