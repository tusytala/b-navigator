# B-NAVIGATOR

Navegador web de texto estilo Lynx para el **MSXVR**, escrito en **VR-BASIC**.
Versión **3.53** (27 de diciembre de 2026), probada en un MSXVR real con la
versión en desarrollo del sistema.

Descarga una página, la muestra como texto en pantalla de 80 columnas
—con la ñ, las tildes y los signos ¿ ¡ en español— y permite recorrer
sus enlaces con el cursor, como en los navegadores de texto de siempre.
Las imágenes de la página aparecen en la lista de enlaces y se pueden
ver a pantalla completa con VR-GL.

## Cómo ejecutarlo

1. Deja los cinco archivos del programa juntos en una carpeta, con las
   carpetas `paginas/`, `imagenes/` y `datos/` dentro de ella.
2. En el MSXVR, entra en VR-BASIC (`basic`), carga `B-NAVIGATOR.BAS`
   y ejecútalo.
3. Escribe una dirección, por ejemplo `https://msxvr.com`, o pulsa solo
   RETURN para buscar con DuckDuckGo Lite.

Los módulos se unen con `MERGE`: el principal `B-NAVIGATOR.BAS` carga
`DESCARGA.ASC`, `RENDER.ASC`, `CURSOR.ASC` y `FAVORITOS.ASC`.

## Entrar identificado en el foro MSXVR

VR-BASIC no puede enviar el formulario de acceso, así que la
autenticación la hace `acceso-foro.sh` con curl en la shell de Linux
del MSXVR (curl no responde en VR-DOS):

1. Instala curl si hace falta y deja `acceso-foro.sh` en la carpeta
   del programa, con permiso de ejecución.
2. Ejecútalo en la shell: `./acceso-foro.sh`. Pide tu usuario y tu
   contraseña del foro, solo ahí, y guarda la sesión en
   `datos/SESION.TXT`. Cada usuario entra con su cuenta.
3. Abre B-NAVIGATOR y escribe `msxvr.es/doc/forum/`. El programa lee
   la sesión y la añade solo a las direcciones del foro.

Para saber si estás dentro, busca `logout` o tu nombre de usuario en
la página con la tecla `/`.


## Entrar en otras webs con formulario de acceso

`acceso-web.sh` es la versión genérica: en la shell de Linux pide la
dirección de acceso, tu usuario y tu contraseña, recoge cookies y
campos ocultos, envía el formulario y guarda la sesión en
`datos/SESION.TXT` si la web usa `sid`.

Sirve para webs con formulario clásico de usuario y contraseña, como
el foro. Las que entran con Google, código por correo o doble factor
necesitan un navegador de verdad o una clave de acceso propia; con
curl no se puede.

## Qué hace

- Muestra la página como texto, pantalla a pantalla, saltando scripts,
  estilos, formularios y navegación.
- Lista los enlaces y las imágenes; se eligen con las flechas y se
  siguen con RETURN. Las imágenes (PNG y JPG) se ven con VR-GL.
- Buscador DuckDuckGo Lite pulsando solo RETURN en la dirección.
- Favoritos con nombre y carpeta, historial, recargar y volver.
- Buscar una palabra dentro de la página.
- Guardar páginas con nombre para leerlas sin conexión, sin duplicar
  la misma dirección, y borrar las guardadas.
- Caché de la última página mostrada.
- ESC o Q detienen la carga mientras la página se está mostrando.
- Todo lo descargado y guardado queda en la carpeta del programa
  (`paginas/`, `imagenes/`, `datos/`), así que no se pierde al apagar.

## Teclas

| Tecla | Acción |
|---|---|
| Flechas | Elegir enlace o imagen |
| RETURN | Seguir el enlace o ver la imagen |
| ESPACIO | Seguir leyendo |
| G | Escribir otra dirección (RETURN solo: buscador) |
| B | Página anterior |
| H | Historial |
| R | Recargar la página |
| A | Guardar favorito |
| F | Ver favoritos |
| / | Buscar una palabra en la página |
| S | Guardar la página con un nombre |
| L | Leer una página guardada |
| X | Borrar una página guardada |
| ? | Ayuda de teclas |
| ESC o Q | Detener la carga / salir |

## Archivos

- `B-NAVIGATOR.BAS` — programa principal: arranque y dirección.
- `DESCARGA.ASC` — lee la sesión del foro, descarga la página y la
  abre por bloques.
- `RENDER.ASC` — convierte el HTML en texto en pantalla.
- `CURSOR.ASC` — lista de enlaces, búsqueda, guardadas e historial.
- `FAVORITOS.ASC` — guardar y elegir favoritos.
- `acceso-foro.sh` — acceso al foro con curl en la shell de Linux.
- `acceso-web.sh` — acceso genérico a webs con formulario clásico.
- `paginas/`, `imagenes/`, `datos/` — carpetas de trabajo del programa.

## Notas

- Para sitios que solo admiten HTTPS, escribe la dirección completa
  con `https://`; si no lleva esquema, el programa añade `http://`.
- La descarga en sí no se puede interrumpir: la interrupción con ESC
  o Q actúa en cuanto la página empieza a mostrarse.
