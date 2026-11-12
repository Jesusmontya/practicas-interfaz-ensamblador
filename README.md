# Prácticas de ensamblador x86

**Alumno:** Jesús Pavel Montoya Cerpa  
**Institución:** Tecnológico Nacional de México, Campus Culiacán

## Proyectos

Cada carpeta contiene un proyecto independiente de Visual Studio.

- [10_OperacionesAritmeticas](practicas/10_OperacionesAritmeticas/)
- [11_PushPop](practicas/11_PushPop/)
- [13_OperacionesLogicas](practicas/13_OperacionesLogicas/)
- [14_DesplazamientoRotacion](practicas/14_DesplazamientoRotacion/)
- [15_StringHexadecimal](practicas/15_StringHexadecimal/)
- [3_ComparacionPrueba](practicas/3_ComparacionPrueba/)
- [4_CapturaDespliegueMensaje](practicas/4_CapturaDespliegueMensaje/)
- [5_Condicionales](practicas/5_Condicionales/)
- [6.1Control de ocupacion de un estacionamiento](practicas/6.1Control%20de%20ocupacion%20de%20un%20estacionamiento/) — pendiente: falta First.asm.
- [6.1MayorMenorIgual](practicas/6.1MayorMenorIgual/)
- [7.1RepetirHastaqueIngreseCero](practicas/7.1RepetirHastaqueIngreseCero/)
- [8_DecrementoIncremento](practicas/8_DecrementoIncremento/)
- [9_ValidacionFormato](practicas/9_ValidacionFormato/)
- [CicloLoop](practicas/CicloLoop/)
- [CiclosNumericos](practicas/CiclosNumericos/)
- [HolaMundoConIrvine](practicas/HolaMundoConIrvine/)
- [HolaMundoSinIrvine](practicas/HolaMundoSinIrvine/)
- [LoteAlmacenadoClase](practicas/LoteAlmacenadoClase/)
- [Practica13_StringHexadecimal](practicas/Practica13_StringHexadecimal/)
- [Practica15 _CrearYGuardarArchivos](practicas/Practica15%20_CrearYGuardarArchivos/)
- [Saltos](practicas/Saltos/)
- [While](practicas/While/)

## Cómo ejecutar

1. En Windows, instala Visual Studio con desarrollo de escritorio con C++ y MASM. Los proyectos utilizan el conjunto de herramientas v145; instálalo o selecciona uno disponible en tu versión.
2. Instala Irvine32 y configura sus rutas. Los proyectos apuntan a `C:\Irvine`; si la biblioteca está en otra carpeta, ajusta las propiedades del proyecto.
3. Abre el archivo `.slnx` de la práctica. Si tu versión de Visual Studio no admite ese formato, abre el archivo `.vcxproj`.
4. Selecciona **Debug | Win32 (x86)**, compila con **Ctrl + Shift + B** y ejecuta con **Ctrl + F5**.

Cada proyecto se compila por separado. El proyecto de control de ocupación de estacionamiento no incluye `First.asm` y está pendiente de completar. El proyecto `HolaMundoSinIrvine` incluye `Irvine32.inc`, por lo que también necesita la biblioteca.
