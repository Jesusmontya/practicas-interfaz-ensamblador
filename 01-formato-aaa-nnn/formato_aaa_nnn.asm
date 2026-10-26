INCLUDE Irvine32.inc

.data
    titulo       BYTE "Practica 01 - Validacion de formato AAA-NNN", 0
    instruccion  BYTE "Escribe una clave (ejemplo ABC-123): ", 0
    valido       BYTE "Formato valido.", 0
    invalido     BYTE "Formato invalido. Debe ser AAA-NNN.", 0
    cadena       BYTE 20 DUP(0)

.code
main PROC
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
    mov edx, OFFSET instruccion
    call WriteString
    mov edx, OFFSET cadena
    mov ecx, SIZEOF cadena
    call ReadString
    cmp eax, 7
    jne FormatoInvalido

    mov esi, OFFSET cadena
    mov ecx, 3
RevisarLetras:
    mov al, [esi]
    cmp al, 'A'
    jb FormatoInvalido
    cmp al, 'Z'
    ja FormatoInvalido
    inc esi
    loop RevisarLetras

    cmp BYTE PTR [esi], '-'
    jne FormatoInvalido
    inc esi
    mov ecx, 3
RevisarDigitos:
    mov al, [esi]
    cmp al, '0'
    jb FormatoInvalido
    cmp al, '9'
    ja FormatoInvalido
    inc esi
    loop RevisarDigitos

    mov edx, OFFSET valido
    jmp MostrarResultado
FormatoInvalido:
    mov edx, OFFSET invalido
MostrarResultado:
    call WriteString
    call Crlf
    exit
main ENDP
END main
