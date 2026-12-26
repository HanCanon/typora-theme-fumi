#!/usr/bin/env python3
"""生成 base.css 里「Fumi Caret」「Fumi Caret Heading」两个空白字体的 @font-face（打印到屏幕，手工贴进 CSS）。

空行里一个字都没有时，WebKit 画光标只看第一个字体的 ascent + descent，别的样式都管不到。
这两个字体只有空格，高度就是想要的光标高度；ascent - descent 和 Lora（98%）一样，所以基线不动，
打第一个字时圆点、表格行都不会跳。改了 Lora 的大小或光标高度，就改下面的数再跑一遍。
"""
import base64, io
from fontTools.fontBuilder import FontBuilder

def make(family, ascent, descent):
    fb = FontBuilder(1000, isTTF=True)
    fb.setupGlyphOrder([".notdef", "space"])
    fb.setupCharacterMap({0x20: "space", 0x200B: "space"})
    fb.setupGlyf({})
    fb.font["glyf"].glyphs = {g: __import__("fontTools.ttLib.tables._g_l_y_f", fromlist=["Glyph"]).Glyph() for g in (".notdef", "space")}
    fb.setupHorizontalMetrics({".notdef": (0, 0), "space": (250, 0)})
    fb.setupHorizontalHeader(ascent=ascent, descent=-descent, lineGap=0)
    fb.setupNameTable({"familyName": family, "styleName": "Regular"})
    fb.setupOS2(sTypoAscender=ascent, sTypoDescender=-descent, sTypoLineGap=0,
                usWinAscent=ascent, usWinDescent=descent, sxHeight=490, sCapHeight=686)
    fb.setupPost(keepGlyphNames=False)
    fb.font.flavor = "woff2"
    out = io.BytesIO(); fb.save(out)
    data = base64.b64encode(out.getvalue()).decode()
    print(f'@font-face {{ font-family: "{family}"; src: url("data:font/woff2;base64,{data}") format("woff2"); font-weight: 100 900; }}')

# 正文：总高 1.38em，在 14–20px 各种字号下取整后都和打了字的光标一样高。空行没有盖子，高度全靠它
make("Fumi Caret", 1050, 330)
# 标题：没有盖子，直接用 Lora 的高度，和打字时一样
make("Fumi Caret Heading", 1006, 272)
