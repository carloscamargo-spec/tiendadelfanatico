#!/usr/bin/env bash
# Clon de la tienda para Wplay.co. Rama independiente de main (Big Bola).
# Descarga el paquete del sitio y lo deja en public/ para que Render lo sirva.
set -euo pipefail
SITE_ZIP_URL="${SITE_ZIP_URL:-https://d2ol7oe51mr4n9.cloudfront.net/user_34ygNkPVEZdmipO0ppjhovievTB/07ed69e5-1d35-4038-95ed-610108931a08.zip}"
rm -rf public && mkdir -p public
curl -fsSL "$SITE_ZIP_URL" -o site.zip
unzip -q site.zip -d public
rm site.zip
test -s public/tienda/index.html
ls public
