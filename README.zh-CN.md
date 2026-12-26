# Fumi

[English](README.md) | 简体中文 | [日本語](README.ja.md)

一款以旧书信为灵感的 [Typora](https://typora.io) 深色主题，适合长时间阅读和写作。

Fumi（文 / ふみ）是日语里「书信、文章」的旧称。主题取材于学者的书桌：泛黄的信纸、手抄本的颜料，还有几枚老式印刷花饰。复古的味道主要放在标题上，正文朴素、好读。

## 特点

- **两套深色配色**：Fumi Green（墨绿）和 Fumi Blue（墨蓝）。没有浅色版。
- **淡淡的纸纹**，跟着正文一起滚动。可以调浓、固定不动，也可以关掉。
- **中文、日文、英文混排**，各用合适的字体。字体都在安装包里，不用另外安装。
- **各种元素风格统一**：警示块、代码块、表格、公式、Mermaid 图表、脚注、侧边栏和源代码模式都做了样式。
- **可以调整**纹理、正文宽度和主要语言。

## 系统要求

目前仅支持 macOS，以及 Typora 1.x 的最新版本。旧版 Typora 不保证完整支持。

推荐 macOS 26 及以上。Mac 版 Typora 用系统自带的 WebKit 显示页面，所以在较旧的 macOS 上会少一些效果：

| macOS | 可能出现的问题 |
|---|---|
| 26 及以上 | 无，全部效果可用 |
| 15 | 长公式和宽表格的边缘不会淡出，改为一直显示滚动条；把表格列拖向右边相邻的一列时，没有提示线 |
| 14 | 除上面的以外，[设置](#设置)里只有 `--page-end` 起作用，其余保持默认 |
| 13.1 及以上的 13.x | 除上面的以外，行内代码里的汉字和假名偏小 |
| 更早 | 不支持：边框、底色、纸纹和图表连线会消失 |

Windows 版在计划中。

## 安装

### 让 Agent 安装

把下面这段话复制给能操作你电脑的 AI Agent，比如 Claude Code 或 Codex：

```text
请把 Typora 主题 Fumi 安装到这台 Mac 上：
1. 从 https://github.com/HanCanon/typora-theme-fumi/releases/latest 下载名为 fumi-v*.zip 的安装包。不要下载 Source code，里面没有字体。
2. 解压，把 fumi-green.css、fumi-blue.css 和 fumi 文件夹放进 ~/Library/Application Support/abnerworks.Typora/themes/。如果以前装过，就替换这三项，不要动文件夹里的其他文件。
3. 装好后，提醒我保存文档并重启 Typora，再到「主题」菜单里选 Fumi Green 或 Fumi Blue。
```

以后更新，再发一遍这段话就行。

### 手动安装

1. 在 [Releases](../../releases) 页面下载 **`fumi-v0.1.0.zip`**。不要下载「Source code (zip)」，也不要用绿色的「Code」按钮，那里面没有字体。
2. 在 Typora 里打开 **偏好设置 → 外观 → 打开主题文件夹**。
3. 解压，把 `fumi-green.css`、`fumi-blue.css` 和 `fumi` 文件夹一起移进主题文件夹，三者放在同一层。
4. 退出并重新打开 Typora，在 **主题** 菜单里选 **Fumi Green** 或 **Fumi Blue**。

安装包约 70 MB，因为完整的中日文字体比较大。

**更新**：替换这三项，再重启 Typora。**卸载**：删掉这三项。

想在一页里看到大部分样式，可以用 Typora 打开 [`demo/demo.zh-CN.md`](demo/demo.zh-CN.md)。内联公式和图表要先在 **偏好设置 → Markdown** 里打开。

## 设置

在主题文件夹里新建 `base.user.css`（已经有就直接打开），写上想改的几行，然后重启 Typora：

```css
:root {
  --texture-level: standard;
  --page-width: wide;
}
```

这是 Typora 官方的自定义样式文件，更新主题时不会被覆盖。

| 设置 | 可选值（第一个是默认） | 作用 |
|---|---|---|
| `--texture-level` | `light`、`standard`、`heavy`、`grain`、`off` | 纸纹的浓淡：淡、标准、浓。`grain` 只留细纸纹，不要斑驳；`off` 是纯色 |
| `--texture-motion` | `scroll`、`still` | 纸纹跟着正文滚动，还是固定不动 |
| `--page-width` | `standard`、`wide`、`full` | 正文宽度：标准、宽、随窗口变宽 |
| `--page-end` | `100vh`，或 `50vh` 之类的长度 | 文末留多少空白，方便把最后一行往上拖 |
| `--main-language` | `chinese`、`japanese` | 设成 `japanese` 后，汉字全部用日文字形 |

字号在 **偏好设置 → 外观 → 字体大小** 里调，整个页面会按比例缩放。

中文文档里只夹了几段日文时，不用改 `--main-language`，给那一段标上语言就行：`<p lang="ja">…</p>`。

## 反馈

遇到问题，欢迎[提 issue](../../issues)，请写上 macOS 和 Typora 的版本，最好附一张截图。

## 从源码使用

仓库里不含字体文件。`scripts/fetch-fonts.sh` 会下载字体并生成斜体，需要 `curl`、`unzip`、`tar`，以及装了 `fonttools` 和 `brotli` 的 Python：

```bash
PYTHON=/path/to/python scripts/fetch-fonts.sh
```

主题本身在 `theme/` 文件夹里。

## 协议

主题代码使用 [MIT 协议](LICENSE)。

**字体不在其内**，各自保留原来的协议：花饰取自 GNU FreeFont（GPL 3.0 或更高版本，带字体例外），其余都是 SIL Open Font License 1.1。来源、改动和协议全文见 [`theme/fumi/fonts/licenses`](theme/fumi/fonts/licenses/README.md)。

## 致谢

感谢这些字体的作者：[霞鹜文楷](https://github.com/lxgw/LxgwWenKai)、[朱雀仿宋](https://github.com/TrionesType/zhuque)、[Klee One](https://github.com/fontworks-fonts/Klee)、[Lora](https://github.com/cyrealtype/Lora-Cyrillic)、[Maple Mono](https://github.com/subframe7536/maple-font)、[GNU FreeFont](https://www.gnu.org/software/freefont/)。
