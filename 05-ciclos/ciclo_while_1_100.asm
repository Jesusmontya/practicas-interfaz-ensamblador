INCLUDE Irvine32.inc

.data
    titulo BYTE "Practica 05A - Ciclo while: numeros del 1 al 100", 0

.code
main PROC
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
    mov ebx, 1
Ciclo:
    cmp ebx, 100
    jg Fin
    mov eax, ebx
    call WriteDec
    call Crlf
    inc ebx
    jmp Ciclo
Fin:
    exit
main ENDP
END main
