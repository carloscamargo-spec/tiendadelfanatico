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
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
unzip -q anillo.zip -d "$stage"
for file in index.html anillo.js motion.js anillo.css indigo.css; do
  test -s "$stage/$file"
done
# Evita reutilizar los scripts y estilos anteriores en los navegadores.
version=$(cksum < anillo.zip | cut -d' ' -f1)
sed -i -E "s/(aficion[.]js|anillo[.]js|motion[.]js|anillo[.]css|indigo[.]css)/\1?v=$version/g" "$stage/index.html"
test -d public/tienda
rm -rf public/tienda/anillo
mv "$stage" public/tienda/anillo
# Destacado de la afición junto al acceso a la app.
sed -i "s|</body>|<script defer data-shop src=\"/tienda/anillo/aficion.js?v=$version\"></script></body>|" public/tienda/index.html
