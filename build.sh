#!/usr/bin/env bash
# Descarga el paquete del sitio y lo deja en public/ para que Render lo sirva.
set -euo pipefail
SITE_ZIP_URL="${SITE_ZIP_URL:-https://d2ol7oe51mr4n9.cloudfront.net/user_34ygNkPVEZdmipO0ppjhovievTB/83934164-0e12-44c1-883c-275019bd2ece.zip}"
rm -rf public && mkdir -p public
curl -fsSL "$SITE_ZIP_URL" -o site.zip
unzip -q site.zip -d public
rm site.zip
ls public
