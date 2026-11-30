; ------------------------------------------------------
; Materia: Lenguajes de Interfaz
; Alumno: Jesús Pavel Montoya Cerpa
; Horario: 9:00 - 10:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 6.1. Control de ocupación de un estacionamiento
; Descripción: Menú de entradas y salidas que incrementa o decrementa los lugares ocupados, sin rebasar la capacidad (10) ni bajar de 0.
; ------------------------------------------------------
INCLUDE Irvine32.inc

CAPACIDAD = 10                      ; numero maximo de lugares del estacionamiento

.data
    titulo     BYTE "=== Control de estacionamiento (capacidad 10) ===", 0
    menu       BYTE "1) Entrada   2) Salida   3) Salir   Opcion: ", 0
    msgOcup    BYTE "Lugares ocupados: ", 0
    msgLibres  BYTE "   Lugares libres: ", 0
    msgLleno   BYTE "Estacionamiento LLENO, no puede entrar otro auto.", 0
    msgVacio   BYTE "Estacionamiento VACIO, no hay autos para salir.", 0
    msgInv     BYTE "Opcion invalida.", 0
    ocupados   DWORD 0              ; contador de autos dentro

.code
main PROC
    mov edx, OFFSET titulo
    call WriteString
    call Crlf

menuPrincipal:
    ; mostrar estado actual
    mov edx, OFFSET msgOcup
    call WriteString
    mov eax, ocupados
    call WriteDec
    mov edx, OFFSET msgLibres
    call WriteString
    mov eax, CAPACIDAD
    sub eax, ocupados               ; libres = capacidad - ocupados
    call WriteDec
    call Crlf

    ; pedir opcion
    mov edx, OFFSET menu
    call WriteString
    call ReadInt                    ; opcion queda en eax

    cmp eax, 1
    je entrada
    cmp eax, 2
    je salida
    cmp eax, 3
    je fin
    mov edx, OFFSET msgInv          ; cualquier otro valor es invalido
    call WriteString
    call Crlf
    jmp menuPrincipal

entrada:
    cmp ocupados, CAPACIDAD         ; ya esta lleno?
    jae lleno
    inc ocupados                    ; incremento: entra un auto
    jmp menuPrincipal
lleno:
    mov edx, OFFSET msgLleno
    call WriteString
    call Crlf
    jmp menuPrincipal

salida:
    cmp ocupados, 0                 ; esta vacio?
    je vacio
    dec ocupados                    ; decremento: sale un auto
    jmp menuPrincipal
vacio:
    mov edx, OFFSET msgVacio
    call WriteString
    call Crlf
    jmp menuPrincipal

fin:
    call WaitMsg
    exit
main ENDP
END main
