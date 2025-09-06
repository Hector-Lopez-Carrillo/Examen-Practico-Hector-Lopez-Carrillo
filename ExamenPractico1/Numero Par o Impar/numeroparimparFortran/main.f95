program par_impar
    implicit none
    integer :: numero

    print *, "Introduce un numero:"
    read *, numero

    if (mod(numero, 2) == 0) then
        print *, "El numero es PAR."
    else
        print *, "El numero es IMPAR."
    end if
end program par_impar
