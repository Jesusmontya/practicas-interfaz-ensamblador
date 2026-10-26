# Prácticas de Interfaz — Ensamblador x86

**Alumno:** Montoya Cerpa, Jesús Pavel  
**Institución:** Tecnológico Nacional de México, Campus Culiacán  
**Entorno:** MASM x86 con la biblioteca `Irvine32`

Este repositorio reúne prácticas de consola elaboradas a partir de los ejercicios de la interfaz. Cada carpeta es un programa independiente y contiene un archivo `.asm` listo para abrirse y compilarse en un proyecto configurado con `Irvine32.inc`.

| Práctica | Tema | Ejemplo de uso |
|---|---|---|
| 01 | Validación `AAA-NNN` | `ABC-123` es válido; `AB1-123` no lo es |
| 05 | Ciclos y condición de salida | Imprime 1–100 y termina al escribir 0 |
| 06 | Control de acceso | PIN `1234`, máximo tres intentos |
| 07 | Estacionamiento | Capacidad máxima de diez carros |
| 09 | Operaciones aritméticas | Suma, resta, multiplicación y división |
| 12 | Cálculo de descarga | Bytes, porcentaje y grupos de 1024 bytes |

## Compilación

1. Instala/configura MASM y la biblioteca Irvine32 en Visual Studio.
2. Crea un proyecto de ensamblador de 32 bits o agrega un archivo `.asm` a uno existente.
3. Copia el contenido de la práctica deseada y compílalo. Cada archivo incluye `Irvine32.inc`.

## Organización

Los programas usan registros de propósito general, comparaciones (`CMP`), saltos condicionales, ciclos y procedimientos de la biblioteca Irvine32 como `ReadInt`, `WriteString`, `WriteDec` y `Crlf`.

> Nota: los programas se ejecutan individualmente; no deben agregarse todos al mismo proyecto a la vez porque cada uno define su propio procedimiento `main`.
