#!/bin/sh
# Acceso generico a una web con formulario de entrada, con curl
# Ejecutar en la shell de Linux, en la carpeta B-NAVIGATOR
# Pide la direccion de acceso, usuario y contrasena solo en la shell
# Guarda cookies y, si la web usa sid, la sesion en datos/SESION.TXT
cd "$(dirname "$0")" || exit 1
printf "Direccion de acceso: "
read DIRECCION
printf "Usuario: "
read USUARIO
printf "Contrasena: "
stty -echo
read CONTRASENA
stty echo
printf "\n"
# Primera visita - recoge cookies y campos ocultos del formulario
curl -s -c cookies.txt -b cookies.txt "$DIRECCION" -o acceso.html
# Campos ocultos habituales - vacios si la web no los usa
TIEMPO=$(grep -o 'name="creation_time" value="[^"]*"' acceso.html | head -1 | sed 's/.*value="//;s/"//')
TOKEN=$(grep -o 'name="form_token" value="[^"]*"' acceso.html | head -1 | sed 's/.*value="//;s/"//')
SID=$(grep -o 'name="sid" value="[^"]*"' acceso.html | head -1 | sed 's/.*value="//;s/"//')
CSRF=$(grep -o 'name="_token" value="[^"]*"' acceso.html | head -1 | sed 's/.*value="//;s/"//')
# Envio del formulario con los nombres de campo mas comunes
curl -s -c cookies.txt -b cookies.txt -e "$DIRECCION" \
  --data-urlencode "username=$USUARIO" \
  --data-urlencode "password=$CONTRASENA" \
  --data-urlencode "login=Login" \
  --data-urlencode "redirect=index.php" \
  --data-urlencode "sid=$SID" \
  --data-urlencode "creation_time=$TIEMPO" \
  --data-urlencode "form_token=$TOKEN" \
  --data-urlencode "_token=$CSRF" \
  "$DIRECCION" -o dentro.html
# Comprobacion - busca salir en la respuesta o en la pagina principal
BASE=$(echo "$DIRECCION" | sed 's|\(https\?://[^/]*/\).*|\1|')
curl -s -b cookies.txt "$BASE" -o indice.html
if grep -qi "logout" dentro.html indice.html; then
  grep -o 'sid=[a-z0-9]*' indice.html dentro.html | head -1 | sed 's/.*sid=//' > datos/SESION.TXT
  echo "Dentro. Sesion guardada en datos/SESION.TXT"
else
  echo "No consta la entrada. La web puede usar otros nombres de campo."
fi
