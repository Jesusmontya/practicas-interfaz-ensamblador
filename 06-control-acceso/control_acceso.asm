INCLUDE Irvine32.inc

.data
    titulo       BYTE "Practica 06 - Control de acceso", 0
    msgPIN       BYTE "Ingrese la clave: ", 0
    msgError     BYTE "Clave incorrecta.", 0
    msgAcceso    BYTE "Acceso permitido.", 0
    msgBloqueo   BYTE "Sistema bloqueado.", 0
    msgIntentos  BYTE "Intentos restantes: ", 0
    claveCorrecta = 1234

.code
main PROC
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
    mov ebx, 3
Intentar:
    mov edx, OFFSET msgPIN
    call WriteString
    call ReadInt
    cmp eax, claveCorrecta
    je Acceso
    mov edx, OFFSET msgError
    call WriteString
    call Crlf
    dec ebx
    jz Bloqueado
    mov edx, OFFSET msgIntentos
    call WriteString
    mov eax, ebx
    call WriteDec
    call Crlf
    jmp Intentar
Acceso:
    mov edx, OFFSET msgAcceso
    jmp Fin
Bloqueado:
    mov edx, OFFSET msgBloqueo
Fin:
    call WriteString
    call Crlf
    exit
main ENDP
END main
