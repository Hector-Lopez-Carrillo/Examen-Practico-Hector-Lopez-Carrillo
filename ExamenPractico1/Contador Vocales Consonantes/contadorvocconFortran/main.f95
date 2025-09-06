program contar_vocales_consonantes
    implicit none
    character(len=1000) :: cadena
    integer :: i, n, vocales, consonantes
    character :: c

    vocales = 0
    consonantes = 0

    print *, "Introduce una cadena:"
    read(*,'(A)') cadena
    n = len_trim(cadena)

    do i = 1, n
        c = cadena(i:i)
        if (is_letter(c)) then
            c = to_lower(c)
            if (index('aeiou', c) > 0) then
                vocales = vocales + 1
            else
                consonantes = consonantes + 1
            end if
        end if
    end do

    print *, "Vocales: ", vocales
    print *, "Consonantes: ", consonantes

contains

    logical function is_letter(ch)
        character, intent(in) :: ch
        integer :: k
        k = iachar(ch)
        is_letter = (k >= iachar('A') .and. k <= iachar('Z')) .or. &
                    (k >= iachar('a') .and. k <= iachar('z'))
    end function is_letter

    character function to_lower(ch)
        character, intent(in) :: ch
        integer :: k, diff
        diff = iachar('a') - iachar('A')
        k = iachar(ch)
        if (k >= iachar('A') .and. k <= iachar('Z')) then
            to_lower = achar(k + diff)
        else
            to_lower = ch
        end if
    end function to_lower

end program contar_vocales_consonantes
