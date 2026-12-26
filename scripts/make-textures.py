"""生成纸纹图片，放进 theme/fumi/textures/（进 Git）。

纹理是 SVG 的 feTurbulence 噪声。以前直接写在 CSS 里，浏览器每次重画都要重算一遍，
开关侧边栏、打字、滚动都会卡；图案本来就是固定的，所以改成事先画好的图片。
这里用系统自带的 WebKit（和 Mac 版 Typora 同一个引擎）画一次，样子和写在 CSS 里时一样。

想改颗粒的粗细、浓淡，就改下面的 TEXTURES 再跑一遍，尺寸要和 base.css 的 --tex-sizes 对上。
用法：python scripts/make-textures.py [输出文件夹]
需要：macOS、swift、Pillow
"""
import base64
import io
import json
import subprocess
import sys
from pathlib import Path

from PIL import Image

OUT = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent / "theme/fumi/textures"

# 名字: (平铺尺寸 px, 出图倍数, feTurbulence 参数, feColorMatrix)
# 按 1 倍出图，视网膜屏由浏览器放大，和滤镜原来的画法一致；直接出 2 倍图颗粒会偏淡。
# 两张大斑驳很柔和，存四分之一大小就够。
TEXTURES = {
    "grain-light": (241, 1, "baseFrequency='0.8' numOctaves='3'",
                    "0 0 0 0 1  0 0 0 0 0.94  0 0 0 0 0.82  0.8 0 0 0 -0.42"),
    "grain-dark": (307, 1, "baseFrequency='0.55' numOctaves='3' seed='7'",
                   "0 0 0 0 0  0 0 0 0 0  0 0 0 0 0  0 0.8 0 0 -0.42"),
    "foxing": (853, 1, "baseFrequency='0.045' numOctaves='3' seed='3'",
               "0 0 0 0 0.05  0 0 0 0 0.02  0 0 0 0 0  2.4 0 0 0 -1.65"),
    "mottle-light": (1097, 0.25, "baseFrequency='0.005' numOctaves='4' seed='11'",
                     "0 0 0 0 1  0 0 0 0 0.9  0 0 0 0 0.7  0 0.4 0 0 -0.19"),
    "mottle-dark": (1361, 0.25, "baseFrequency='0.004' numOctaves='4' seed='23'",
                    "0 0 0 0 0  0 0 0 0 0  0 0 0 0 0  0.7 0 0 0 -0.3"),
}


def svg(size, noise, matrix):
    # filter 区域必须锁定为 x=0 y=0 width=1 height=1，否则平铺接缝处会出现直线
    return (f"<svg xmlns='http://www.w3.org/2000/svg' width='{size}' height='{size}'>"
            f"<filter id='f' x='0' y='0' width='1' height='1'>"
            f"<feTurbulence type='fractalNoise' {noise} stitchTiles='stitch'/>"
            f"<feColorMatrix values='{matrix}'/></filter>"
            f"<rect width='100%' height='100%' filter='url(#f)'/></svg>")


# 在 WebKit 里把每张 SVG 画进画布，返回 {名字: PNG 的 data URI}
DRAW_JS = """
const out = {};
for (const [name, size, scale, svg] of jobs) {
  const im = new Image();
  im.src = 'data:image/svg+xml,' + encodeURIComponent(svg);
  await im.decode();
  const c = document.createElement('canvas');
  c.width = c.height = Math.round(size * scale);
  const x = c.getContext('2d');
  x.imageSmoothingQuality = 'high';
  x.drawImage(im, 0, 0, c.width, c.height);
  out[name] = c.toDataURL('image/png');
}
return JSON.stringify(out);
"""

SWIFT = """
import Cocoa
import WebKit
let input = try! JSONSerialization.jsonObject(with: FileHandle.standardInput.readDataToEndOfFile()) as! [String: Any]
let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
let web = WKWebView(frame: NSRect(x: 0, y: 0, width: 100, height: 100))
class Loaded: NSObject, WKNavigationDelegate {
  func webView(_ w: WKWebView, didFinish n: WKNavigation!) {
    w.callAsyncJavaScript(input["js"] as! String, arguments: ["jobs": input["jobs"]!], in: nil, in: .page) { r in
      switch r {
      case .success(let v): print(v as! String); exit(0)
      case .failure(let e): FileHandle.standardError.write("\\(e)\\n".data(using: .utf8)!); exit(1)
      }
    }
  }
}
let loaded = Loaded()
web.navigationDelegate = loaded
web.loadHTMLString("<!doctype html>", baseURL: nil)
DispatchQueue.main.asyncAfter(deadline: .now() + 30) { exit(2) }
app.run()
"""

jobs = [[name, size, scale, svg(size, noise, matrix)] for name, (size, scale, noise, matrix) in TEXTURES.items()]
result = subprocess.run(["swift", "-e", SWIFT], input=json.dumps({"js": DRAW_JS, "jobs": jobs}).encode(),
                        stdout=subprocess.PIPE, check=True)
OUT.mkdir(parents=True, exist_ok=True)
for name, uri in json.loads(result.stdout).items():
    image = Image.open(io.BytesIO(base64.b64decode(uri.split(",")[1]))).convert("RGBA")
    path = OUT / f"{name}.webp"
    image.save(path, "WEBP", lossless=True, quality=100, method=6)
    print(f"{path.name}  {image.width}px  {path.stat().st_size // 1024} KB")
