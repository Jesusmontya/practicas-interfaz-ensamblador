; ------------------------------------------------------
; Materia: Lenguajes de Interfaz
; Alumno: Jesús Pavel Montoya Cerpa
; Horario: 9:00 - 10:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 10. Obtención de una cadena decimal
; Descripción: Convierte un número entero a su cadena de dígitos decimales ASCII mediante divisiones sucesivas entre 10.
; ------------------------------------------------------
INCLUDE Irvine32.inc

.data
    pedir     BYTE "Ingresa un numero entero positivo: ", 0
    msgRes    BYTE "Cadena decimal obtenida: ", 0
    msgLong   BYTE "Cantidad de digitos: ", 0
    cadena    BYTE 11 DUP(0)        ; hasta 10 digitos (32 bits) + terminador 0

.code
main PROC
    mov edx, OFFSET pedir
    call WriteString
    call ReadDec                    ; el numero queda en eax

    ; Convertir el numero en eax a una cadena de digitos ASCII.
    ; Se divide entre 10 repetidamente; cada residuo es un digito
    ; (de derecha a izquierda), asi que se llena la cadena desde el final.
    mov edi, OFFSET cadena + 10     ; apunta a la posicion del terminador
    mov BYTE PTR [edi], 0
    mov ebx, 10                     ; divisor
    mov ecx, 0                      ; contador de digitos

convertir:
    mov edx, 0                      ; limpiar edx antes de div (edx:eax / ebx)
    div ebx                         ; eax = cociente, edx = residuo (0-9)
    add dl, '0'                     ; convertir residuo a caracter ASCII
    dec edi                         ; retroceder una posicion
    mov [edi], dl                   ; guardar el digito
    inc ecx
    cmp eax, 0                      ; quedan digitos?
    jne convertir

    ; Mostrar la cadena resultante (edi apunta al primer digito)
    mov edx, OFFSET msgRes
    call WriteString
    mov edx, edi
    call WriteString
    call Crlf

    mov edx, OFFSET msgLong
    call WriteString
    mov eax, ecx
    call WriteDec
    call Crlf

    call WaitMsg
    exit
main ENDP
END main
