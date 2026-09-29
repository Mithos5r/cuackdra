#!/usr/bin/env bash
# Genera los assets fuente de marca (splash + icono) a partir de la imagen
# original. Ejecutar desde la raiz del proyecto:
#
#   bash tool/brand/generate_brand_assets.sh
#
# Datos medidos de `cuackdra/icono/cuackdra_icon.png` (1024x1024, fondo
# transparente), con escaneo a resolucion completa y umbral alfa > 8:
#
#   caja envolvente del pato : x=69 y=18, 882 x 994 px
#   proporcion real          : 994/882 = 1.1270
#
# Por eso el pipeline recorta primero a la caja del pato y despues escala.
# Escalar el lienzo entero a un tamano no cuadrado deformaria la marca, y
# pedir "X% del lienzo" sin recortar daria en realidad X% * 86.1%.
#
# Aqui `pct` es el porcentaje del lienzo que ocupa el ALTO del arte, que es la
# dimension limitante y la que decide si cabe en la zona segura del icono
# adaptativo (66dp de 108dp = 61.1%).
set -euo pipefail

SRC="cuackdra/icono/cuackdra_icon.png"
OUT="tool/brand"
LIGHT="#BAE6FD"   # azul cian claro  == AppColors.skyBlue
DARK="#0A1128"    # azul noche

# Caja envolvente medida, para recortar solo el pato.
CROP="882:994:69:18"
# Proporcion real del arte (ancho:alto = 1 : 1.1270).
PROP=1.1270

# tam <porcentaje-del-lienzo-que-ocupa-el-alto-del-arte> -> "ancho:alto"
# El alto manda; el ancho sale de la proporcion real para no deformar.
tam() {
  local pct=$1
  local h=$(( 1024 * pct / 100 ))
  local w=$(( h * 10000 / 11270 ))
  echo "${w}:${h}"
}

# Lienzo opaco del color indicado, con el pato recortado y centrado encima.
# -pix_fmt rgb24 => sin canal alfa (requisito de App Store en iOS).
# El ,format=rgba justo despues del color source es obligatorio: la fuente
# lavfi nace en YUV y el roundtrip a RGB se come un bit por canal
# (#BAE6FD salia como #B9E5FD).
compose_opaque() {
  local bg=$1 pct=$2 dest=$3
  local dim; dim=$(tam "$pct")
  ffmpeg -y -loglevel error \
    -f lavfi -i "color=c=${bg}:s=1024x1024,format=rgba" \
    -i "$SRC" \
    -filter_complex "[1:v]crop=${CROP},scale=${dim}:flags=lanczos,format=rgba[mark];\
[0:v][mark]overlay=(W-w)/2:(H-h)/2:format=auto" \
    -frames:v 1 -pix_fmt rgb24 "$dest"
}

# Lienzo transparente con el pato recortado y centrado. Conserva el alfa.
compose_alpha() {
  local pct=$1 dest=$2
  local dim; dim=$(tam "$pct")
  ffmpeg -y -loglevel error \
    -f lavfi -i "color=c=black@0:s=1024x1024,format=rgba" \
    -i "$SRC" \
    -filter_complex "[1:v]crop=${CROP},scale=${dim}:flags=lanczos,format=rgba[mark];\
[0:v][mark]overlay=(W-w)/2:(H-h)/2:format=auto" \
    -frames:v 1 -pix_fmt rgba "$dest"
}

# Silueta blanca solida: el alfa del pato se usa como mascara sobre una capa
# blanca. Es lo que necesitan los iconos monocromo (Android 13+ y PWA).
# alphamerge exige que ambas entradas midan lo mismo, asi que la mascara se
# rellena a 1024x1024 con 0 (= transparente) antes de fusionarla.
compose_mono() {
  local pct=$1 dest=$2
  local dim; dim=$(tam "$pct")
  ffmpeg -y -loglevel error \
    -i "$SRC" \
    -filter_complex "[0:v]crop=${CROP},alphaextract,scale=${dim}:flags=lanczos,\
format=gray,pad=1024:1024:(ow-iw)/2:(oh-ih)/2:color=black[mask];\
color=c=white:s=1024x1024,format=rgba[canvas];\
[canvas][mask]alphamerge" \
    -frames:v 1 -pix_fmt rgba "$dest"
}

mkdir -p "$OUT"

# 1) Foreground del icono adaptativo de Android.
#    61% = zona segura del adaptive icon (66dp de 108dp = 61.1%). El alto del
#    pato es el limitante. Ya viene con el padding putting, por eso el config
#    usa adaptive_icon_foreground_inset: 0.
compose_alpha 61 "$OUT/icon_foreground.png"

# 2) Icono completo opaco, modo claro. 76% sobrevive a la mascara superelipse
#    que iOS aplica encima. Base de iOS, legacy Android, web y AppIcon.
compose_opaque "$LIGHT" 76 "$OUT/icon_full_light.png"

# 3) Icono completo opaco, modo oscuro. Solo lo consume la aparicion "dark" de
#    iOS 18+; el sistema pone su propio fondo detras.
compose_opaque "$DARK" 76 "$OUT/icon_full_dark.png"

# 4) Silueta blanca para iconos monocromo (Android 13+ y PWA monochrome).
compose_mono 61 "$OUT/icon_monochrome.png"

# 5) Marca del splash: pre-Android 12, LaunchScreen de iOS y splash de web.
#    55% para que la marca respire en formato vertical.
compose_alpha 55 "$OUT/splash_logo.png"

echo "Assets generados en $OUT/:"
for f in "$OUT"/*.png; do
  printf '  %-30s %8d bytes\n' "${f#./}" "$(stat -f%z "$f")"
done
echo
echo "Verificacion:"
python3 tool/brand/verify_brand_assets.py
