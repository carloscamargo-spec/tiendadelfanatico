#!/usr/bin/env bash
# Descarga el paquete del sitio y lo deja en public/ para que Render lo sirva.
set -euo pipefail
SITE_ZIP_URL="${SITE_ZIP_URL:-https://d2ol7oe51mr4n9.cloudfront.net/user_34ygNkPVEZdmipO0ppjhovievTB/91705023-6774-4933-b262-ad5472a00a25.zip}"
rm -rf public && mkdir -p public
curl -fsSL "$SITE_ZIP_URL" -o site.zip
unzip -q site.zip -d public
rm site.zip
ls public
