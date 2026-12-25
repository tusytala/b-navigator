REMM ===============================================
REMM NAVEGADOR WEB DE TEXTO v3.30 - estilo Lynx
REMM ===============================================

REMM --- Velocidad - enteros y factor 5 ---
REMM DEFINT hace enteras las variables sin sufijo
REMM Las variables sin sufijo seran enteras, mas rapidas
DEFINT A-Z
REMM Permite archivos numerados hasta el 6
REMM Permite tener abiertos varios archivos a la vez
MAXFILES = 6
REMM SPEED 5 es cinco veces la velocidad normal
REMM SPEED 1 seria la normal y 0 detiene todo
REMM Multiplica la velocidad de ejecucion
CALL SPEED(5)

REMM --- Datos del navegador ---
REMM Reserva espacio para una tabla de datos
DIM ENL$(100)
REMM Reserva espacio para una tabla de datos
DIM HIST$(50)
REMM Reserva espacio para una tabla de datos
DIM FAV$(50)
REMM Reserva espacio para una tabla de datos
DIM HSEL(50)
REMM Reserva espacio para una tabla de datos
DIM HPG(50)
REMM Pantalla de texto clasica - colores y 80 columnas
REMM Pantalla de texto clasica
SCREEN 0
REMM Fija el numero de columnas de la pantalla
WIDTH 80
REMM Oculta las teclas de funcion de abajo
KEY OFF
REMM Color del texto y del fondo
COLOR 11, 1, 1
REMM Borra la pantalla
CLS
REMM Guarda un valor en una variable
ANCHO = 76
REMM Guarda un valor en una variable
PAGINA = 22
REMM Guarda un valor en una variable
NH = 0

REMM --- Inicializa las funciones de red ---
REMM Inicializa las funciones de red
CALL NETINI

REMM ===============================================
REMM DIRECCION - pide la pagina a visitar
REMM ===============================================
REMM Etiqueta - marca el punto al que saltan GOTO y GOSUB
@DIRECCION:
REMM Muestra texto en pantalla
PRINT "NAVEGADOR DE TEXTO v3.30"
REMM Muestra texto en pantalla
PRINT "Inicio: https://msxvr.com (solo RETURN)"
REMM Pide un dato al usuario y lo guarda
INPUT "Direccion (URL)"; URL$
REMM Solo hace lo siguiente si se cumple la condicion
IF URL$ = "" THEN URL$ = "https://msxvr.com"
REMM Salta a otra parte del programa
IF LEFT$(URL$, 4) = "http" THEN GOTO @IR
REMM Guarda un valor en una variable
URL$ = "http://" + URL$
REMM Etiqueta - marca el punto al que saltan GOTO y GOSUB
@IR:
REMM Llama a una subrutina y vuelve al terminar
GOSUB @DESCARGA
REMM Llama a una subrutina y vuelve al terminar
GOSUB @RENDER
REMM Salta a otra parte del programa
GOTO @CURSOR


REMM Une este modulo con el programa principal
MERGE "DESCARGA.ASC"
REMM Une este modulo con el programa principal
MERGE "RENDER.ASC"
REMM Une este modulo con el programa principal
MERGE "CURSOR.ASC"
REMM Une este modulo con el programa principal
MERGE "FAVORITOS.ASC"
