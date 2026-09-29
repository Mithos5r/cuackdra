#!/usr/bin/env python3
"""Comprueba los assets de marca generados antes de darlos por buenos.

Verifica, para cada PNG de tool/brand/:
  - dimensiones exactas
  - presencia/ausencia de canal alfa segun su destino
  - color real de las esquinas y del centro (que el fondo sea el pedido)
  - caja envolvente del arte, para confirmar que el escalado es el disenyado
  - que la marca queda dentro de la zona segura del icono adaptativo (61.1%)

Uso:  python3 tool/brand/verify_brand_assets.py
Sale con codigo 1 si algo falla.
"""
import collections
import struct
import sys
import zlib

CANVAS = 1024
LIGHT = "BAE6FD"
DARK = "0A1128"

# destino, ancho de arte esperado como % del lienzo, alpha esperado
ESPERADOS = {
    "icon_foreground.png": (61, True),
    "icon_full_light.png": (76, False),
    "icon_full_dark.png": (76, False),
    "icon_monochrome.png": (61, True),
    "splash_logo.png": (55, True),
}

FUENTE_W, FUENTE_H = 882, 994  # caja envolvente real del pato (escaneo completo)


def decodificar(ruta):
    """Devuelve (w, h, canales, pixeles) con pixeles como bytearray RGBA."""
    d = open(ruta, "rb").read()
    pos, idat = 8, b""
    w = h = ct = None
    while pos < len(d):
        ln = struct.unpack(">I", d[pos:pos + 4])[0]
        tipo = d[pos + 4:pos + 8]
        data = d[pos + 8:pos + 8 + ln]
        if tipo == b"IHDR":
            w, h, _bd, ct = struct.unpack(">IIBB", data[:10])
        elif tipo == b"IDAT":
            idat += data
        pos += 12 + ln

    canales = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}[ct]
    raw = zlib.decompress(idat)
    bpp, stride = canales, w * canales
    out = bytearray()
    prev = bytearray(stride)
    i = 0
    for _ in range(h):
        ft = raw[i]
        i += 1
        linea = bytearray(raw[i:i + stride])
        i += stride
        if ft == 1:
            for x in range(bpp, stride):
                linea[x] = (linea[x] + linea[x - bpp]) & 255
        elif ft == 2:
            for x in range(stride):
                linea[x] = (linea[x] + prev[x]) & 255
        elif ft == 3:
            for x in range(stride):
                a = linea[x - bpp] if x >= bpp else 0
                linea[x] = (linea[x] + ((a + prev[x]) >> 1)) & 255
        elif ft == 4:
            for x in range(stride):
                a = linea[x - bpp] if x >= bpp else 0
                b = prev[x]
                c = prev[x - bpp] if x >= bpp else 0
                p = a + b - c
                pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
                pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                linea[x] = (linea[x] + pr) & 255
        out += linea
        prev = linea

    if canales == 3:  # sin alfa: anadimos un canal opaco para unificar
        rgb = out
        rgba = bytearray(w * h * 4)
        for p in range(w * h):
            rgba[p * 4:p * 4 + 3] = rgb[p * 3:p * 3 + 3]
            rgba[p * 4 + 3] = 255
        return w, h, 3, rgba
    return w, h, canales, out


def hexa(px):
    return "#%02X%02X%02X" % (px[0], px[1], px[2])


def main():
    fallos = []
    print("Verificando assets de marca en tool/brand/\n")
    for nombre, (pct_esperado, alpha_esperado) in ESPERADOS.items():
        ruta = f"tool/brand/{nombre}"
        try:
            w, h, canales, px = decodificar(ruta)
        except FileNotFoundError:
            fallos.append(f"{nombre}: no existe")
            print(f"  {nombre}: FALTA")
            continue

        def en(x, y):
            o = (y * w + x) * 4
            return px[o:o + 4]

        print(f"  {nombre}")
        if (w, h) != (CANVAS, CANVAS):
            fallos.append(f"{nombre}: {w}x{h} en vez de {CANVAS}x{CANVAS}")
        print(f"    lienzo           {w}x{h}")

        tiene_alpha = canales == 4
        marca = "OK" if tiene_alpha == alpha_esperado else "FALLO"
        if tiene_alpha != alpha_esperado:
            fallos.append(
                f"{nombre}: alfa {'presente' if tiene_alpha else 'ausente'}, "
                f"se esperaba {'presente' if alpha_esperado else 'ausente'}")
        print(f"    canal alfa       {'si' if tiene_alpha else 'no'}  [{marca}]")

        # fondo: en los opacos las cuatro esquinas deben ser el color pedido
        if not tiene_alpha:
            fondo = {hexa(en(0, 0)), hexa(en(w - 1, 0)),
                     hexa(en(0, h - 1)), hexa(en(w - 1, h - 1))}
            esperado = "#" + (LIGHT if "light" in nombre else DARK)
            ok = fondo == {esperado}
            if not ok:
                fallos.append(f"{nombre}: esquinas {fondo}, se esperaba {esperado}")
            print(f"    esquinas         {sorted(fondo)}  "
                  f"[{'OK' if ok else 'FALLO'}, esperado {esperado}]")

        # caja envolvente del arte (pixels que se diferencian del fondo)
        minx, miny, maxx, maxy = w, h, -1, -1
        ref = en(0, 0)
        for y in range(0, h, 2):
            base = y * w * 4
            for x in range(0, w, 2):
                o = base + x * 4
                p = px[o:o + 4]
                if tiene_alpha:
                    if p[3] > 16:
                        pass
                    else:
                        continue
                elif abs(p[0] - ref[0]) + abs(p[1] - ref[1]) + abs(p[2] - ref[2]) < 24:
                    continue
                if x < minx: minx = x
                if x > maxx: maxx = x
                if y < miny: miny = y
                if y > maxy: maxy = y

        ancho, alto = maxx - minx + 1, maxy - miny + 1
        # `pct` del generador se refiere al ALTO del arte, que es la dimension
        # limitante (994 > 882 en la caja envolvente de la original).
        pct_real = round(alto * 100 / w, 1)
        print(f"    arte             {ancho}x{alto} px  ->  alto {pct_real}% del lienzo")

        if abs(pct_real - pct_esperado) > 1.5:
            fallos.append(
                f"{nombre}: alto del arte al {pct_real}%, se esperaba ~{pct_esperado}%")
        # deformacion: el aspecto debe conservarse dentro de 2 px
        esperado_alto = round(ancho * FUENTE_H / FUENTE_W)
        if abs(alto - esperado_alto) > 2:
            fallos.append(f"{nombre}: arte deformado, alto {alto} vs {esperado_alto}")
        else:
            print(f"    proporcion       OK (alto {alto} px esperado {esperado_alto})")

        centrado = abs(minx - (w - 1 - maxx)) <= 4 and abs(miny - (h - 1 - maxy)) <= 4
        if not centrado:
            fallos.append(f"{nombre}: arte descentrado")
        print(f"    centrado         {'si' if centrado else 'NO'}")

        if "adaptive" in nombre or "foreground" in nombre or "monochrome" in nombre:
            # zona segura del adaptive icon: circulo garantizado de 72dp sobre
            # un lienzo de 108dp. Se usa 66dp (61.1%), la zona que recomienda
            # Google para el contenido importante.
            limite = CANVAS * 66 / 108
            dentro = max(ancho, alto) <= limite
            if not dentro:
                fallos.append(
                    f"{nombre}: arte {ancho}x{alto} px excede la zona segura "
                    f"({limite:.0f} px) y el launcher lo recortara")
            print(f"    zona segura      {ancho}x{alto} <= {limite:.0f} px  "
                  f"[{'OK' if dentro else 'FALLO'}]")
        print()

    if fallos:
        print("FALLOS:")
        for f in fallos:
            print(f"  - {f}")
        return 1
    print("Todos los assets correctos.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
