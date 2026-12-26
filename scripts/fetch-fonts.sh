#!/usr/bin/env bash
# 下载主题用的字体，放进 theme/fumi/fonts/。中日文的七份大字体用不压缩的 TTF，其余小的用 woff2。
#
# 字体文件不进 Git（一百多 MB，每换一次版本仓库就胖一次），这个脚本记下了每个文件的
# 来源和版本，换电脑或升级字体时重新跑一遍即可。授权说明会一起下载，进 Git。
# 授权：正文、标题和代码用的字体都是 SIL OFL；花饰（❧ ❦）取自 GNU FreeFont 的 FreeSerif，是 GPLv3 + 字体例外。
#
# 用法：scripts/fetch-fonts.sh
# 需要：curl、unzip、tar，以及装了 fonttools 和 brotli 的 Python。
# 找 Python 的顺序：环境变量 PYTHON 指定的 → PATH 上的 python3、python。
# Windows 上在 Git Bash 里跑（没有真机试过）。

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/theme/fumi/fonts"
has_fonttools() { "$1" -I -c 'import fontTools, brotli' >/dev/null 2>&1; }
if [ -n "${PYTHON:-}" ]; then
  has_fonttools "$PYTHON" || { echo "PYTHON 指定的 $PYTHON 用不了，或者没装 fonttools 和 brotli"; exit 1; }
else
  for p in python3 python; do
    if has_fonttools "$p"; then PYTHON="$p"; break; fi
  done
  [ -n "${PYTHON:-}" ] || { echo "没找到装了 fonttools 和 brotli 的 Python。装好后用 PYTHON=路径 指定"; exit 1; }
fi
# -I 不受当前目录和环境变量影响；-X utf8 让 Windows 上也按 UTF-8 读写
py() { "$PYTHON" -I -X utf8 "$@"; }
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
# 下载缓存：设了 FONT_CACHE 就把原始文件留在那里，重跑时不再重复下载
CACHE="${FONT_CACHE:-$TMP/cache}"
mkdir -p "$CACHE"

# ---- 版本（升级时改这里） ----
WENKAI_VER="v1.530"      # 霞鹜文楷  https://github.com/lxgw/LxgwWenKai
ZHUQUE_VER="v0.212"      # 朱雀仿宋（技术预览版） https://github.com/TrionesType/zhuque
FREEFONT_VER="20120503" # GNU FreeFont（目前最新的正式版） https://www.gnu.org/software/freefont/
MAPLE_VER="v7.9"         # Maple Mono（代码字体，只要西文版）https://github.com/subframe7536/maple-font
GF_COMMIT="169b5d65c6764a0faf1a1753f187c64d5b8ab44f"   # Lora、Klee One 取 Google Fonts 仓库的这个提交（2026-12-02）
GF="https://raw.githubusercontent.com/google/fonts/$GF_COMMIT/ofl"

mkdir -p "$OUT/licenses"

get() {
  if [ ! -s "$CACHE/$2" ]; then echo "下载 $2"; curl -fsSL --retry 5 --retry-all-errors -o "$CACHE/$2.part" "$1" && mv "$CACHE/$2.part" "$CACHE/$2"; fi
  cp "$CACHE/$2" "$TMP/$2"
}

get "https://github.com/lxgw/LxgwWenKai/releases/download/$WENKAI_VER/LXGWWenKai-Regular.ttf" LXGWWenKai-Regular.ttf
get "https://github.com/lxgw/LxgwWenKai/releases/download/$WENKAI_VER/LXGWWenKai-Medium.ttf"  LXGWWenKai-Medium.ttf
get "https://github.com/TrionesType/zhuque/releases/download/$ZHUQUE_VER/ZhuqueFangsong-$ZHUQUE_VER.zip" zhuque.zip
get "$GF/kleeone/KleeOne-Regular.ttf"      KleeOne-Regular.ttf
get "$GF/kleeone/KleeOne-SemiBold.ttf"     KleeOne-SemiBold.ttf
get "$GF/lora/Lora%5Bwght%5D.ttf"          Lora.ttf
get "$GF/lora/Lora-Italic%5Bwght%5D.ttf"   Lora-Italic.ttf
get "https://ftp.gnu.org/gnu/freefont/freefont-otf-$FREEFONT_VER.tar.gz" freefont.tar.gz
get "https://github.com/subframe7536/maple-font/releases/download/$MAPLE_VER/MapleMono-Woff2.zip" maple.zip

# 授权说明
curl -fsL -o "$OUT/licenses/LXGWWenKai-OFL.txt" "https://raw.githubusercontent.com/lxgw/LxgwWenKai/$WENKAI_VER/OFL.txt"
curl -fsL -o "$OUT/licenses/KleeOne-OFL.txt"    "$GF/kleeone/OFL.txt"
curl -fsL -o "$OUT/licenses/Lora-OFL.txt"       "$GF/lora/OFL.txt"

# 朱雀仿宋：压缩包里取 TTF 和授权
mkdir "$TMP/zhuque"
unzip -q "$TMP/zhuque.zip" -d "$TMP/zhuque"
ZQ_TTF="$(find "$TMP/zhuque" -name 'ZhuqueFangsong-Regular.ttf' -print -quit)"
ZQ_LIC="$(find "$TMP/zhuque" \( -iname 'OFL*.txt' -o -iname 'LICENSE*' \) -print -quit)"
[ -n "$ZQ_TTF" ] || { echo "压缩包里没找到 ZhuqueFangsong-Regular.ttf"; exit 1; }
cp "$ZQ_TTF" "$TMP/ZhuqueFangsong-Regular.ttf"
if [ -n "$ZQ_LIC" ]; then cp "$ZQ_LIC" "$OUT/licenses/ZhuqueFangsong-OFL.txt"
else curl -fsL -o "$OUT/licenses/ZhuqueFangsong-OFL.txt" "https://raw.githubusercontent.com/TrionesType/zhuque/master/LICENSE.txt"; fi

# 花饰：FreeSerif 里只取 ❧ ☙ ❦ ☜ 四个字：二级标题的 ❧、分隔线的 ❦、
# 脚注定义行末「返回正文」的指示手 ☜。
# 它的花饰取自 URW 公开的 Zapf Dingbats 复刻版，和 Mac 自带的 Zapf Dingbats 几乎一样。
# 截子集算是改动了字体，按 GPL 照样以 GPL 发布；授权全文和原字体的声明（含字体例外）放进 licenses/。
mkdir "$TMP/freefont"
tar -xzf "$TMP/freefont.tar.gz" -C "$TMP/freefont"
FF_DIR="$(dirname "$(find "$TMP/freefont" -name 'FreeSerif.otf' -print -quit)")"
[ -f "$FF_DIR/FreeSerif.otf" ] || { echo "压缩包里没找到 FreeSerif.otf"; exit 1; }
cp "$FF_DIR/COPYING" "$OUT/licenses/FreeFont-GPL-3.0.txt"
cat > "$OUT/licenses/FreeFont-NOTICE.txt" <<NOTICE
FreeSerif-Hedera.woff2 是 GNU FreeFont $FREEFONT_VER 的 FreeSerif.otf 的子集，
只保留 U+2619 ☙、U+261C ☜、U+2766 ❦、U+2767 ❧ 四个字，由 scripts/fetch-fonts.sh 用 fontTools 截取并转成 woff2。
修改日期：2026-12-20。这个子集仍以 GPLv3 或更新版本发布，并保留下面的字体例外。
This is a modified version (a four-glyph subset, made 2026-12-20) of FreeSerif from GNU FreeFont $FREEFONT_VER,
released under the GNU GPL v3 or later, with the font exception below extended to it.
对应的源码 / Corresponding source: https://ftp.gnu.org/gnu/freefont/freefont-src-$FREEFONT_VER.tar.gz
（发布页也附一份 / also attached to the release），截取方法 / how the subset is made: scripts/fetch-fonts.sh
原字体 / Original font: https://www.gnu.org/software/freefont/
授权全文见 FreeFont-GPL-3.0.txt。以下是原字体附带的声明：

$(py -c 'import sys; from fontTools.ttLib import TTFont; n=TTFont(sys.argv[1])["name"]; print(n.getDebugName(0)); print(); print(n.getDebugName(13))' "$FF_DIR/FreeSerif.otf" | tr -d '\r')
NOTICE
echo "截取 FreeSerif-Hedera.woff2"
py -m fontTools.subset "$FF_DIR/FreeSerif.otf" --unicodes=U+2619,U+261C,U+2766,U+2767 \
  --flavor=woff2 --no-hinting --name-IDs='*' --output-file="$OUT/FreeSerif-Hedera.woff2" 2>/dev/null

# 代码字体 Maple Mono：官方发布的就是 woff2，直接取四个文件（每个约 80KB）。
# 代码块只用常规体；粗体、斜体给源代码模式里的 **加粗**、*强调* 用，免得浏览器硬描粗、硬拉斜。
mkdir "$TMP/maple"
unzip -q "$TMP/maple.zip" -d "$TMP/maple"
for f in Regular Italic Bold BoldItalic; do
  MM="$(find "$TMP/maple" -name "MapleMono-$f.ttf.woff2" -print -quit)"
  [ -n "$MM" ] || { echo "压缩包里没找到 MapleMono-$f"; exit 1; }
  cp "$MM" "$OUT/MapleMono-$f.woff2"
done
cp "$(find "$TMP/maple" -name 'LICENSE.txt' -print -quit)" "$OUT/licenses/MapleMono-OFL.txt"

# 五份大字体直接复制作者发布的 TTF，不压缩：woff2 每次打开文档都要先解压，文楷一份就要约 200 毫秒。
for f in LXGWWenKai-Regular LXGWWenKai-Medium ZhuqueFangsong-Regular KleeOne-Regular KleeOne-SemiBold; do
  echo "复制 $f.ttf"
  cp "$TMP/$f.ttf" "$OUT/$f.ttf"
done

# Lora 很小，解压几乎不花时间，转成 woff2。
# 必须用 woff2.compress 只压缩、不改数据：Lora 有保留名，按 OFL 只有数据没变才能沿用原名。
# 用 TTFont.save 会改掉内部的修改时间，就算改动过了。
for f in Lora Lora-Italic; do
  echo "转换 $f.woff2"
  py -c 'import sys; from fontTools.ttLib import woff2; woff2.compress(sys.argv[1], sys.argv[2])' \
    "$TMP/$f.ttf" "$OUT/$f.woff2"
done

# 中文斜体：文楷没有斜体，浏览器只会固定拉斜约 14 度（CSS 的 oblique 角度在 WebKit 里不起作用），
# 比 Lora 斜体（约 4～6 度）斜得多。所以自己把字形拉斜 7 度，做成真正的斜体。
# 改过字形的文楷不能再用保留名「霞鹜」「LXGW」，make-oblique.py 会把字体内部的名字换掉。
# 假名同理，从 Klee One 里只截假名拉斜（很小）。每个大文件要一两分钟。
OBLIQUE_ANGLE=7
py -c "
r=[(0x3040,0x309F),(0x30A0,0x30FF),(0x31F0,0x31FF),(0xFF66,0xFF9F)]
print(''.join(chr(c) for a,b in r for c in range(a,b+1)))" > "$TMP/kana.txt"
echo "拉斜 FumiKana-Oblique.woff2"
py "$ROOT/scripts/make-oblique.py" "$TMP/KleeOne-Regular.ttf" "$OUT/FumiKana-Oblique.woff2" \
  --angle "$OBLIQUE_ANGLE" --name "Fumi Kana Oblique" --text-file "$TMP/kana.txt"
echo "拉斜 FumiKai-Oblique.ttf"
py "$ROOT/scripts/make-oblique.py" "$TMP/LXGWWenKai-Regular.ttf" "$OUT/FumiKai-Oblique.ttf" \
  --angle "$OBLIQUE_ANGLE" --name "Fumi Kai Oblique"
echo "拉斜 FumiKai-MediumOblique.ttf"
py "$ROOT/scripts/make-oblique.py" "$TMP/LXGWWenKai-Medium.ttf" "$OUT/FumiKai-MediumOblique.ttf" \
  --angle "$OBLIQUE_ANGLE" --name "Fumi Kai Oblique" --style "Medium Oblique"

ls -lh "$OUT"
