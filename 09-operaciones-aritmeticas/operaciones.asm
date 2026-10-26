INCLUDE Irvine32.inc

.data
    titulo    BYTE "Practica 09 - Operaciones aritmeticas", 0
    sumaMsg   BYTE "50 + 20 - 15 = ", 0
    mulMsg    BYTE "25 * 3 = ", 0
    divMsg    BYTE "125 / 12: cociente = ", 0
    resMsg    BYTE ", residuo = ", 0
    imulMsg   BYTE "-5 * 3 = ", 0

.code
main PROC
    mov edx, OFFSET titulo
    call WriteString
    call Crlf

    mov edx, OFFSET sumaMsg
    call WriteString
    mov eax, 50
    add eax, 20
    sub eax, 15
    call WriteDec
    call Crlf

    mov edx, OFFSET mulMsg
    call WriteString
    mov eax, 25
    mov ebx, 3
    mul ebx
    call WriteDec
    call Crlf

    mov edx, OFFSET divMsg
    call WriteString
    mov eax, 125
    xor edx, edx
    mov ebx, 12
    div ebx
    mov esi, edx
    call WriteDec
    mov edx, OFFSET resMsg
    call WriteString
    mov eax, esi
    call WriteDec
    call Crlf

    mov edx, OFFSET imulMsg
    call WriteString
    mov eax, -5
    imul eax, eax, 3
    call WriteInt
    call Crlf
    exit
main ENDP
END main
