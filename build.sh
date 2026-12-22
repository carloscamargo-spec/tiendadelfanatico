#!/usr/bin/env bash
# Clon de la tienda para Wplay.com. Rama independiente de main (Big Bola).
# Descarga el paquete del sitio y lo deja en public/ para que Render lo sirva.
set -euo pipefail
SITE_ZIP_URL="${SITE_ZIP_URL:-https://d2ol7oe51mr4n9.cloudfront.net/user_34ygNkPVEZdmipO0ppjhovievTB/699fbefe-0576-467a-9964-1883152048bb.zip}"
rm -rf public && mkdir -p public
curl -fsSL "$SITE_ZIP_URL" -o site.zip
unzip -q site.zip -d public
rm site.zip
test -s public/tienda/index.html
ls public
