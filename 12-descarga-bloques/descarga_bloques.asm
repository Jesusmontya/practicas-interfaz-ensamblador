INCLUDE Irvine32.inc

.data
    TAMANO_TOTAL  DWORD 100000
    BLOQUES_REC   DWORD 125
    TAM_BLOQUE    DWORD 512
    TAM_GRUPO     DWORD 1024
    msg1          BYTE "Bytes descargados: ", 0
    msg2          BYTE "Bytes pendientes: ", 0
    msg3          BYTE "Porcentaje entero de avance: ", 0
    msg4          BYTE "Grupos completos de 1024: ", 0
    msg5          BYTE ", residuo: ", 0

.code
main PROC
    ; Bytes descargados = bloques recibidos * tamano de bloque
    mov eax, BLOQUES_REC
    mul TAM_BLOQUE
    mov esi, eax                 ; conserva bytes descargados
    mov edx, OFFSET msg1
    call WriteString
    mov eax, esi
    call WriteDec
    call Crlf

    ; Pendientes = total - descargados
    mov eax, TAMANO_TOTAL
    sub eax, esi
    mov edi, eax
    mov edx, OFFSET msg2
    call WriteString
    mov eax, edi
    call WriteDec
    call Crlf

    ; Porcentaje entero = descargados * 100 / total
    mov eax, esi
    mov ebx, 100
    mul ebx
    div TAMANO_TOTAL
    mov edx, OFFSET msg3
    call WriteString
    call WriteDec
    call Crlf

    ; Grupos completos y residuo de los bytes descargados
    mov eax, esi
    xor edx, edx
    div TAM_GRUPO
    mov ebx, edx
    mov edx, OFFSET msg4
    call WriteString
    call WriteDec
    mov edx, OFFSET msg5
    call WriteString
    mov eax, ebx
    call WriteDec
    call Crlf
    exit
main ENDP
END main
