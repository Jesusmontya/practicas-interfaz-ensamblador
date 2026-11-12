# Prácticas de interfaz — Ensamblador x86

**Alumno:** Jesús Pavel Montoya Cerpa  
**Institución:** Tecnológico Nacional de México, Campus Culiacán

Este repositorio reúne ejercicios de ensamblador para Windows. Cada práctica es independiente.

## Contenido

- Las carpetas numeradas en la raíz contienen las prácticas que ya estaban en el repositorio: validación, ciclos, control de acceso, estacionamiento, operaciones y cálculo de descarga.
- [proyectos-zip](proyectos-zip/) contiene los proyectos del archivo de prácticas, cada uno en su propia carpeta con sus archivos de Visual Studio.

### Proyectos del ZIP

- [10_OperacionesAritmeticas](proyectos-zip/10_OperacionesAritmeticas/)
- [11_PushPop](proyectos-zip/11_PushPop/)
- [13_OperacionesLogicas](proyectos-zip/13_OperacionesLogicas/)
- [14_DesplazamientoRotacion](proyectos-zip/14_DesplazamientoRotacion/)
- [15_StringHexadecimal](proyectos-zip/15_StringHexadecimal/)
- [3_ComparacionPrueba](proyectos-zip/3_ComparacionPrueba/)
- [4_CapturaDespliegueMensaje](proyectos-zip/4_CapturaDespliegueMensaje/)
- [5_Condicionales](proyectos-zip/5_Condicionales/)
- [6.1Control de ocupacion de un estacionamiento](proyectos-zip/6.1Control%20de%20ocupacion%20de%20un%20estacionamiento/) — incompleto: el ZIP no incluye el archivo First.asm.
- [6.1MayorMenorIgual](proyectos-zip/6.1MayorMenorIgual/)
- [7.1RepetirHastaqueIngreseCero](proyectos-zip/7.1RepetirHastaqueIngreseCero/)
- [8_DecrementoIncremento](proyectos-zip/8_DecrementoIncremento/)
- [9_ValidacionFormato](proyectos-zip/9_ValidacionFormato/)
- [CicloLoop](proyectos-zip/CicloLoop/)
- [CiclosNumericos](proyectos-zip/CiclosNumericos/)
- [HolaMundoConIrvine](proyectos-zip/HolaMundoConIrvine/)
- [HolaMundoSinIrvine](proyectos-zip/HolaMundoSinIrvine/)
- [LoteAlmacenadoClase](proyectos-zip/LoteAlmacenadoClase/)
- [Practica13_StringHexadecimal](proyectos-zip/Practica13_StringHexadecimal/)
- [Practica15 _CrearYGuardarArchivos](proyectos-zip/Practica15%20_CrearYGuardarArchivos/)
- [Saltos](proyectos-zip/Saltos/)
- [While](proyectos-zip/While/)

## Cómo abrir un proyecto del ZIP

1. En Windows, instala Visual Studio con el desarrollo de escritorio con C++ y las herramientas de MASM. Los proyectos indican la herramienta v145; si tu versión no la tiene, Visual Studio puede pedirte instalarla o cambiar la versión del conjunto de herramientas.
2. Instala la biblioteca Irvine32 y configura sus rutas. Los proyectos incluyen referencias a `C:\Irvine`; ajusta las propiedades del proyecto si la instalaste en otra ubicación. La biblioteca no viene incluida en este repositorio.
3. Abre el archivo `.slnx` de la práctica. Si tu versión de Visual Studio no admite `.slnx`, abre el `.vcxproj` o utiliza una versión compatible.
4. Selecciona **Debug | Win32 (x86)** y compila con **Ctrl + Shift + B**; ejecuta con **Ctrl + F5**. Cada proyecto se compila por separado.

La carpeta de estacionamiento del ZIP no contiene `First.asm`, por lo que no se puede compilar tal como se recibió. Hay otra práctica de estacionamiento en la raíz del repositorio. Aunque uno de los proyectos se llama `HolaMundoSinIrvine`, su código incluye `Irvine32.inc`. Las configuraciones originales pueden necesitar ajustes según tu instalación.
