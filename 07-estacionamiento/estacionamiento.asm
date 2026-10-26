INCLUDE Irvine32.inc

.data
    titulo       BYTE "Practica 07 - Estacionamiento (capacidad: 10)", 0
    menu         BYTE "1) Entra carro  2) Sale carro  0) Salir", 0
    actuales     BYTE "Carros actuales: ", 0
    entrada      BYTE "Seleccione una opcion: ", 0
    lleno        BYTE "Estacionamiento lleno. No se permite el acceso.", 0
    vacio        BYTE "Estacionamiento vacio. No pueden salir mas carros.", 0
    invalida     BYTE "Opcion no valida.", 0

.code
main PROC
    mov ebx, 0
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
Menu:
    mov edx, OFFSET actuales
    call WriteString
    mov eax, ebx
    call WriteDec
    call Crlf
    mov edx, OFFSET menu
    call WriteString
    call Crlf
    mov edx, OFFSET entrada
    call WriteString
    call ReadInt
    cmp eax, 0
    je Fin
    cmp eax, 1
    je Entrar
    cmp eax, 2
    je Salir
    mov edx, OFFSET invalida
    call WriteString
    call Crlf
    jmp Menu
Entrar:
    cmp ebx, 10
    je Lleno
    inc ebx
    cmp ebx, 10
    jne Menu
Lleno:
    mov edx, OFFSET lleno
    call WriteString
    call Crlf
    jmp Menu
Salir:
    cmp ebx, 0
    je Vacio
    dec ebx
    cmp ebx, 0
    jne Menu
Vacio:
    mov edx, OFFSET vacio
    call WriteString
    call Crlf
    jmp Menu
Fin:
    exit
main ENDP
END main
