"""把一个字体的字形整体拉斜，做成「斜体」字体文件（TTF 或 woff2，看输出文件的后缀）。

为什么要自己做：文楷没有斜体，浏览器只能用固定的角度（约 14 度）硬拉斜；
CSS 的 `font-style: oblique 7deg` 在 WebKit（Mac 版 Typora）里不会按角度拉斜，中文会直接直立。
而 Lora 斜体自己只斜约 4～6 度，两边不一致。所以自己按想要的角度拉斜一份。

授权：霞鹜文楷是 OFL，允许修改；但改过字形的版本不能再用保留名「霞鹜」「LXGW」等，
所以脚本会把字体内部的名字全部换成 --name 给的名字。

用法（Python 要装 fonttools 和 brotli）：
  python scripts/make-oblique.py 输入.ttf/.woff2 输出.ttf/.woff2 --angle 7 --name "Fumi Kai Oblique"
  只截部分字：加 --text-file 某个文件，只保留文件里出现的字。
"""
import argparse
import math

from fontTools.pens.recordingPen import DecomposingRecordingPen
from fontTools.pens.transformPen import TransformPen
from fontTools.pens.ttGlyphPen import TTGlyphPen
from fontTools.subset import Options, Subsetter
from fontTools.ttLib import TTFont


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("src")
    ap.add_argument("dst")
    ap.add_argument("--angle", type=float, required=True, help="倾斜角度（度）")
    ap.add_argument("--name", required=True, help="新字体的家族名（不能含原字体的保留名）")
    ap.add_argument("--style", default="Oblique", help="样式名，如 Oblique、Medium Oblique")
    ap.add_argument("--text-file", help="只保留这个文件里出现的字")
    a = ap.parse_args()
    if not a.dst.endswith((".ttf", ".woff2")):
        ap.error("输出文件的后缀要是 .ttf 或 .woff2")

    font = TTFont(a.src)
    if a.text_file:
        text = open(a.text_file, encoding="utf-8").read()
        opt = Options()
        opt.layout_features = ["*"]
        opt.name_IDs = ["*"]
        sub = Subsetter(opt)
        sub.populate(text=text)
        sub.subset(font)

    # 绕字身中部（升部和降部的中点）拉斜，而不是绕基线：
    # 这样字形整体不往右偏，中文方块字还待在原来的格子里，字距不受影响
    hhea = font["hhea"]
    mid = (hhea.ascent + hhea.descent) / 2
    k = math.tan(math.radians(a.angle))
    matrix = (1, 0, k, 1, -k * mid, 0)

    gs = font.getGlyphSet()
    glyf, hmtx = font["glyf"], font["hmtx"]
    new = {}
    for name in font.getGlyphOrder():
        rec = DecomposingRecordingPen(gs)
        gs[name].draw(rec)
        pen = TTGlyphPen(None)
        rec.replay(TransformPen(pen, matrix))
        new[name] = pen.glyph()
    for name, g in new.items():
        glyf[name] = g
        g.recalcBounds(glyf)
        adv, _ = hmtx[name]
        hmtx[name] = (adv, getattr(g, "xMin", 0))

    font["post"].italicAngle = -a.angle
    hhea.caretSlopeRise, hhea.caretSlopeRun = 1000, round(1000 * k)
    os2 = font["OS/2"]
    os2.fsSelection = (os2.fsSelection | 0x0200) & ~0x0040   # 置 OBLIQUE 位，去掉 REGULAR 位
    font["head"].macStyle |= 0x02

    # 改名：去掉原字体的名字（含保留名），换成新名字
    full = f"{a.name} {a.style}"
    ps = full.replace(" ", "-")
    names = font["name"]
    for rec in list(names.names):
        if rec.nameID in (1, 2, 3, 4, 6, 16, 17, 18, 21, 22):
            names.removeNames(nameID=rec.nameID)
    for nid, val in ((1, a.name), (2, "Regular"), (3, ps), (4, full), (6, ps), (16, a.name), (17, a.style)):
        names.setName(val, nid, 3, 1, 0x409)
        names.setName(val, nid, 1, 0, 0)

    font.flavor = "woff2" if a.dst.endswith(".woff2") else None   # None 就是不压缩的 TTF
    font.save(a.dst)
    print(f"{a.dst}: {len(new)} 个字形，倾斜 {a.angle} 度")


if __name__ == "__main__":
    main()
