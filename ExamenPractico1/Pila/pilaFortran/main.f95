program pila
    implicit none
    integer, parameter :: MAX = 100
    integer :: stack(MAX), top = 0, opcion, valor, i

    do
        print *, "MENU:"
        print *, "1. Push (apilar)"
        print *, "2. Pop (desapilar)"
        print *, "3. Mostrar"
        print *, "4. Salir"
        read *, opcion

        select case (opcion)
        case (1)
            if (top >= MAX) then
                print *, "Pila llena"
            else
                print *, "Ingrese valor:"
                read *, valor
                top = top + 1
                stack(top) = valor
            end if
        case (2)
            if (top <= 0) then
                print *, "Pila vacia"
            else
                print *, "Elemento eliminado:", stack(top)
                top = top - 1
            end if
        case (3)
            if (top <= 0) then
                print *, "Pila vacia"
            else
                print *, "Contenido de la pila:"
                do i = top, 1, -1
                    print *, stack(i)
                end do
            end if
        case (4)
            exit
        case default
            print *, "Opcion invalida"
        end select
    end do
end program pila