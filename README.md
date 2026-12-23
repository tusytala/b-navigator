# B-NAVIGATOR

Navegador web de texto estilo Lynx para el **MSXVR**, escrito en **VR-BASIC**.
Versión **3.30** (23 de diciembre de 2026), probada en un MSXVR real.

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
   RETURN para abrir la página de inicio.

Los módulos se unen con `MERGE`: el principal `B-NAVIGATOR.BAS` carga
`DESCARGA.ASC`, `RENDER.ASC`, `CURSOR.ASC` y `FAVORITOS.ASC`.

## Qué hace

- Muestra la página como texto, pantalla a pantalla, saltando scripts
  y estilos.
- Lista los enlaces y las imágenes; se eligen con las flechas y se
  siguen con RETURN. Las imágenes (PNG y JPG) se ven con VR-GL.
- Favoritos, historial, recargar y volver a la página anterior.
- Buscar una palabra dentro de la página.
- Guardar páginas con nombre para leerlas sin conexión, sin duplicar
  la misma dirección, y borrar las guardadas.
- ESC o Q detienen la carga mientras la página se está mostrando.
- Todo lo descargado y guardado queda en la carpeta del programa
  (`paginas/`, `imagenes/`, `datos/`), así que no se pierde al apagar.

## Teclas

| Tecla | Acción |
|---|---|
| Flechas | Elegir enlace o imagen |
| RETURN | Seguir el enlace o ver la imagen |
| ESPACIO | Seguir leyendo |
| G | Escribir otra dirección |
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
- `DESCARGA.ASC` — descarga la página y la abre por bloques.
- `RENDER.ASC` — convierte el HTML en texto en pantalla.
- `CURSOR.ASC` — lista de enlaces, búsqueda, guardadas e historial.
- `FAVORITOS.ASC` — guardar y elegir favoritos.
- `paginas/`, `imagenes/`, `datos/` — carpetas de trabajo del programa.

## Notas

- Para sitios que solo admiten HTTPS, escribe la dirección completa
  con `https://`; si no lleva esquema, el programa añade `http://`.
- La descarga en sí no se puede interrumpir: la interrupción con ESC
  o Q actúa en cuanto la página empieza a mostrarse.
