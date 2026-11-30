; ------------------------------------------------------
; Materia: Lenguajes de Interfaz
; Alumno: Jesús Pavel Montoya Cerpa
; Horario: 9:00 - 10:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 13. Obtención de una cadena hexadecimal
; Descripción: Lee un número hexadecimal con ReadHex y lo despliega en formato hexadecimal.
; ------------------------------------------------------
INCLUDE Irvine32.inc

.data
    mensaje BYTE "Ingresa un número hexadecimal (ej. 1A4F): ", 0
    Result BYTE "El número hexadecimal ingresado es: ", 0

.code
main PROC
    ; Mostrar mensaje para solicitar el valor hexadecimal
    mov edx, OFFSET mensaje
    call WriteString

    ; Leer un número hexadecimal desde el teclado 
    ; (La función ReadHex almacena el valor numérico resultante directamente en el registro EAX)
    call ReadHex

    ; Mostrar el mensaje de resultado
    mov edx, OFFSET Result
    call WriteString

    ; Escribir el valor actual de EAX en la consola en formato hexadecimal
    call WriteHex
    call Crlf

    exit
main ENDP
END main
