; ------------------------------------------------------
; Materia: Lenguajes de Interfaz
; Alumno: Jesús Pavel Montoya Cerpa
; Horario: 9:00 - 10:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 9. PUSH y POP
; Descripción: Guarda valores de registros en la pila con PUSH y los recupera con POP.
; ------------------------------------------------------
INCLUDE Irvine32.inc

.code
main PROC

	mov eax,40  : movemos el 40 a eax
	push eax    ; copiamos el valor de eax a la pila
	nop

	mov eax, 0       ; Limpiamos eax
    pop eax          ; Sacamos el valor de la pila y lo regresamos a eax
	nop

	exit
main ENDP
END main

