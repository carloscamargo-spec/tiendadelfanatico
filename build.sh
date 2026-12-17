#!/usr/bin/env bash
# Descarga el paquete del sitio y lo deja en public/ para que Render lo sirva.
set -euo pipefail
SITE_ZIP_URL="${SITE_ZIP_URL:-https://d2ol7oe51mr4n9.cloudfront.net/user_34ygNkPVEZdmipO0ppjhovievTB/a894e9e5-b3d5-420c-a9d8-88ff1c2f0504.zip}"
rm -rf public && mkdir -p public
curl -fsSL "$SITE_ZIP_URL" -o site.zip
unzip -q site.zip -d public
rm site.zip
ls public

# Instala la aplicación en la ruta existente sin modificar otras secciones.
unzip -tq anillo.zip
mkdir -p public/tienda/anillo
unzip -qo anillo.zip -d public/tienda/anillo
test -s public/tienda/anillo/index.html
