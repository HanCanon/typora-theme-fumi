# Fumi

English | [简体中文](README.zh-CN.md) | [日本語](README.ja.md)

A dark, letter-inspired theme for [Typora](https://typora.io), made for long hours of reading and writing.

*Fumi* (文 / ふみ) is an old Japanese word for a letter, or for writing in general. The theme borrows from a scholar's desk: aged paper, manuscript pigments, and a few printers' ornaments. The headings carry the old-fashioned character. The body text stays plain and easy to read.

## Features

- **Two dark color schemes**: Fumi Green (deep green) and Fumi Blue (ink blue). There is no light version.
- **A subtle paper texture** that scrolls with the text. You can make it stronger, keep it still, or turn it off.
- **Chinese, Japanese and English set together**, each with a font chosen for it. All fonts are included in the release.
- **Everything styled to match**: alerts, code blocks, tables, math, Mermaid diagrams, footnotes, the sidebar and source code mode.
- **Settings** for texture, page width and main language.

## Requirements

Fumi supports macOS only, with the latest version of Typora 1.x. Older versions of Typora are not guaranteed to work fully.

macOS 26 or later is recommended. Typora on macOS draws pages with the system's WebKit, so some effects are missing on older versions:

| macOS | What may go wrong |
|---|---|
| 26 or later | Nothing. All effects work |
| 15 | Long equations and wide tables do not fade at the edges and always show a scroll bar instead. No guide line appears when you drag a table column to the next column on its right |
| 14 | All of the above. Also, `--page-end` is the only one of the [settings](#settings) that works; the others stay at their defaults |
| 13.1 to 13.x | All of the above. Also, Chinese and Japanese characters in inline code look too small |
| Earlier | Not supported: borders, backgrounds, the paper texture and diagram lines disappear |

A Windows version is planned.

## Install

### With an AI agent

Copy this prompt into an agent that can work on your computer, such as Claude Code or Codex:

```text
Install the Typora theme Fumi on this Mac:
1. Download the package named fumi-v*.zip from https://github.com/HanCanon/typora-theme-fumi/releases/latest. Do not download "Source code": it does not contain the fonts.
2. Unzip it, then put fumi-green.css, fumi-blue.css and the fumi folder into ~/Library/Application Support/abnerworks.Typora/themes/. If they are already there, replace those three items. Do not touch anything else in that folder.
3. When you are done, remind me to save my documents, restart Typora, and choose Fumi Green or Fumi Blue from the Themes menu.
```

To update later, send the same prompt again.

### By hand

1. Download **`fumi-v0.1.0.zip`** from the [Releases](../../releases) page. Do not use "Source code (zip)" or the green "Code" button: those do not contain the fonts.
2. In Typora, open **Preferences → Appearance → Open Theme Folder**.
3. Unzip the download, then move `fumi-green.css`, `fumi-blue.css` and the `fumi` folder into the theme folder. Keep them side by side.
4. Quit and reopen Typora, then choose **Fumi Green** or **Fumi Blue** from the **Themes** menu.

The download is about 70 MB because complete Chinese and Japanese fonts are large.

**To update**, replace the same three items and restart Typora. **To uninstall**, delete them.

To see most of the styles on one page, open [`demo/demo.en.md`](demo/demo.en.md) in Typora. Inline math and diagrams must be enabled in **Preferences → Markdown**.

## Settings

Create a file named `base.user.css` in the theme folder, or open it if it already exists. Add the lines you want to change, then restart Typora:

```css
:root {
  --texture-level: standard;
  --page-width: wide;
}
```

This is Typora's own file for custom styles, so updating the theme does not overwrite it.

| Setting | Values (default first) | What it does |
|---|---|---|
| `--texture-level` | `light`, `standard`, `heavy`, `grain`, `off` | Strength of the paper texture. `grain` keeps the fine grain without the blotches. `off` is a plain color |
| `--texture-motion` | `scroll`, `still` | Whether the paper scrolls with the text or stays still behind it |
| `--page-width` | `standard`, `wide`, `full` | Width of the text column. `full` follows the window |
| `--page-end` | `100vh`, or any length such as `50vh` | Empty space after the last line, so that you can scroll it up the window |
| `--main-language` | `chinese`, `japanese` | `japanese` shows all kanji in their Japanese forms |

To change the text size, use **Preferences → Appearance → Font Size**. The whole page scales with it.

For a Japanese passage in a document that is mainly in another language, leave `--main-language` alone and mark the passage instead: `<p lang="ja">…</p>`.

## Feedback

If something looks wrong, please [open an issue](../../issues) and include your macOS and Typora versions. A screenshot helps.

## Building from source

The repository does not include the font files. `scripts/fetch-fonts.sh` downloads them and builds the slanted versions. It needs `curl`, `unzip`, `tar`, and a Python with `fonttools` and `brotli`:

```bash
PYTHON=/path/to/python scripts/fetch-fonts.sh
```

The theme itself is in `theme/`. Comments in the source are in Chinese.

## License

The theme code is released under the [MIT License](LICENSE).

**The fonts are not covered by it.** Each keeps its own license: the SIL Open Font License 1.1 for all of them except the ornaments, which come from GNU FreeFont (GPL 3.0 or later, with the font exception). Sources, changes and full license texts are in [`theme/fumi/fonts/licenses`](theme/fumi/fonts/licenses/README.md).

## Thanks

To the makers of [LXGW WenKai](https://github.com/lxgw/LxgwWenKai), [Zhuque Fangsong](https://github.com/TrionesType/zhuque), [Klee One](https://github.com/fontworks-fonts/Klee), [Lora](https://github.com/cyrealtype/Lora-Cyrillic), [Maple Mono](https://github.com/subframe7536/maple-font) and [GNU FreeFont](https://www.gnu.org/software/freefont/).
