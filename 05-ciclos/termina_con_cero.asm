INCLUDE Irvine32.inc

.data
    titulo   BYTE "Practica 05B - Captura hasta escribir 0", 0
    mensaje  BYTE "Introduce un numero (0 para terminar): ", 0
    salida   BYTE "Programa terminado.", 0

.code
main PROC
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
Ciclo:
    mov edx, OFFSET mensaje
    call WriteString
    call ReadInt
    cmp eax, 0
    je Fin
    call WriteDec
    call Crlf
    jmp Ciclo
Fin:
    mov edx, OFFSET salida
    call WriteString
    call Crlf
    exit
main ENDP
END main
