program cronometro
    implicit none
    integer :: h, m, s

    h = 0; m = 0; s = 0

    print *, "Presiona Ctrl+C para detener el cronometro."

    do
        write(*,'(i2.2,":",i2.2,":",i2.2)', advance="no") h, m, s
        call sleep(1)
        write(*,'(a)', advance="yes") " "

        s = s + 1
        if (s == 60) then
            s = 0
            m = m + 1
        end if
        if (m == 60) then
            m = 0
            h = h + 1
        end if
    end do
end program cronometro