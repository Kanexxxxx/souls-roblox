"""Reduz uma textura para o tamanho do Roblox uma única vez, sem perda extra.

Usa o filtro Lanczos (o de melhor qualidade) e grava em PNG (sem compressão com perda).
Mapas de relevo (normal) são renormalizados depois de reduzir, para não perder a força do relevo.
Mapas de aspereza e metal saem em tons de cinza (1 canal), como o Roblox espera.

Uso:
    py tools\reduzir-textura.py ENTRADA.png SAIDA.png --tamanho 1024 [--tipo cor|normal|cinza]
"""

import argparse
import sys
from pathlib import Path

import numpy as np
from PIL import Image

TAMANHOS = (256, 512, 1024)


def reduzir(entrada: Path, saida: Path, tamanho: int, tipo: str) -> None:
    img = Image.open(entrada)
    if max(img.size) < tamanho:
        sys.exit(f"A imagem ({img.size[0]}x{img.size[1]}) é menor que {tamanho}: não aumente, use o tamanho original.")

    if tipo == "cinza":
        img = img.convert("L")
    elif img.mode not in ("RGB", "RGBA"):
        img = img.convert("RGBA" if "A" in img.getbands() else "RGB")

    proporcao = tamanho / max(img.size)
    novo = (max(1, round(img.size[0] * proporcao)), max(1, round(img.size[1] * proporcao)))
    img = img.resize(novo, Image.Resampling.LANCZOS)

    if tipo == "normal":
        rgb = np.asarray(img.convert("RGB"), dtype=np.float32) / 255.0 * 2.0 - 1.0
        comprimento = np.linalg.norm(rgb, axis=-1, keepdims=True)
        rgb = rgb / np.maximum(comprimento, 1e-6)
        img = Image.fromarray(np.clip((rgb + 1.0) * 0.5 * 255.0 + 0.5, 0, 255).astype(np.uint8), "RGB")

    saida.parent.mkdir(parents=True, exist_ok=True)
    img.save(saida, format="PNG", optimize=True)
    print(f"{entrada.name} -> {saida.name}: {img.size[0]}x{img.size[1]} ({tipo})")


def main() -> None:
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("entrada", type=Path)
    p.add_argument("saida", type=Path)
    p.add_argument("--tamanho", type=int, choices=TAMANHOS, default=1024)
    p.add_argument("--tipo", choices=("cor", "normal", "cinza"), default="cor")
    a = p.parse_args()
    if a.saida.suffix.lower() != ".png":
        sys.exit("A saída precisa ser .png (sem perda).")
    if a.entrada.resolve() == a.saida.resolve():
        sys.exit("Não sobrescreva o original: grave em outro arquivo.")
    reduzir(a.entrada, a.saida, a.tamanho, a.tipo)


if __name__ == "__main__":
    main()
