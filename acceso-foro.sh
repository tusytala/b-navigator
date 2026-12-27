#!/bin/sh
# Acceso al foro MSXVR con curl - deja el sid en datos/SESION.TXT
# Ejecutar en la shell de Linux, en la carpeta B-NAVIGATOR
cd "$(dirname "$0")" || exit 1
printf "Usuario: "
read USUARIO
printf "Contrasena: "
stty -echo
read CONTRASENA
stty echo
printf "\n"
curl -s -c cookies.txt -b cookies.txt "http://msxvr.es/doc/forum/ucp.php?mode=login" -o acceso.html
TIEMPO=$(grep -o 'name="creation_time" value="[^"]*"' acceso.html | head -1 | sed 's/.*value="//;s/"//')
TOKEN=$(grep -o 'name="form_token" value="[^"]*"' acceso.html | head -1 | sed 's/.*value="//;s/"//')
SID=$(grep -o 'name="sid" value="[^"]*"' acceso.html | head -1 | sed 's/.*value="//;s/"//')
curl -s -c cookies.txt -b cookies.txt -e "http://msxvr.es/doc/forum/ucp.php?mode=login" --data-urlencode "username=$USUARIO" --data-urlencode "password=$CONTRASENA" --data-urlencode "login=Login" --data-urlencode "redirect=index.php" --data-urlencode "sid=$SID" --data-urlencode "creation_time=$TIEMPO" --data-urlencode "form_token=$TOKEN" "http://msxvr.es/doc/forum/ucp.php?mode=login&sid=$SID" -o dentro.html
curl -s -b cookies.txt "http://msxvr.es/doc/forum/index.php" -o indice.html
if grep -qi "logout" indice.html; then
  grep -o 'sid=[a-z0-9]*' indice.html | head -1 | sed 's/sid=//' > datos/SESION.TXT
  echo "Dentro. Sesion guardada en datos/SESION.TXT"
else
  echo "No entro. Revisa usuario y contrasena."
fi
