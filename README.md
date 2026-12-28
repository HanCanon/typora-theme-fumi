<h1 align="center">Fumi</h1>

<p align="center">A dark, letter-inspired theme for <a href="https://typora.io">Typora</a>,<br>made for long hours of reading and writing.</p>

<p align="center">
  English ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a>
</p>

<p align="center">
  <a href="../../releases/latest"><strong>Download</strong></a> ·
  <a href="#install">Install</a> ·
  <a href="#settings">Settings</a>
</p>

<p align="center">
  <img src="images/header.en.webp" alt="Fumi, a dark theme for Typora: two letters set in Fumi Green and Fumi Blue">
</p>

*Fumi* (文 / ふみ) is an old Japanese word for a letter, or for writing in general. The headings carry the old-fashioned character, while the body text stays plain and easy to read.

- Two dark color schemes that share one design. There is no light version.
- Fonts for Chinese, Japanese, English and code are included.
- Tables, code, alerts, math, diagrams, footnotes, the sidebar and source code mode are all styled to match.
- The paper texture, the page width and the main language can be [changed](#settings).

## Two color schemes

Both appear in the **Themes** menu. If you are not sure which to pick, start with Fumi Green.

![Fumi Green: a Typora window with the outline, a heading, body text and a list](images/green.en.webp)

![Fumi Blue: a Typora window with an equation and a Python code block](images/blue.en.webp)

## A closer look

### Fonts

Chinese is set in LXGW WenKai, Japanese kana in Klee One, and English in Lora. Headings in Chinese use Zhuque Fangsong, and code uses Maple Mono.

![Chinese in LXGW WenKai, Japanese in Klee One and English in Lora, on three slips of paper](images/fonts.en.webp)

### Paper texture

The texture scrolls with the text. It is light by default, and you can make it stronger, keep it still, or turn it off.

![The same page with the paper texture off, light (default), standard and heavy](images/paper.en.webp)

### Code and alerts

Code blocks, quotes and alerts share one frame, and each of the five alerts has its own color.

![A code block and the five alerts: Tip, Note, Important, Warning and Caution](images/blocks.en.webp)

### Tables, math and diagrams

Tables, equations and Mermaid diagrams use the same fonts and colors as the text.

![A table, a flowchart and an equation in Fumi Blue](images/charts.en.webp)

## Requirements

Fumi needs macOS 13.1 or later and the latest version of Typora 1.x. macOS 26 or later is recommended, because some effects are missing on older versions. A Windows version is planned.

<details>
<summary>What is missing on older versions of macOS</summary>

Typora on macOS draws pages with the system's WebKit, so some effects are missing on older versions. Older versions of Typora are not guaranteed to work fully.

| macOS | What may go wrong |
|---|---|
| 26 or later | Nothing. All effects work |
| 15 | Long equations and wide tables do not fade at the edges and always show a scroll bar instead. No guide line appears when you drag a table column to the next column on its right; after you scroll a wide table sideways, the handle for dragging rows sits to the left of the table |
| 14 | All of the above. Also, `--page-end` is the only one of the [settings](#settings) that works; the others stay at their defaults |
| 13.1 to 13.x | All of the above. Also, Chinese and Japanese characters in inline code look too small |
| Earlier | Not supported: borders, backgrounds, the paper texture and diagram lines disappear |

</details>

## Install

### With an AI agent

Copy this prompt into an agent that can work on your computer, such as Claude Code or Codex:

```text
Install the Typora theme Fumi on this Mac:

1. Download the package named fumi-v*.zip from
   https://github.com/HanCanon/typora-theme-fumi/releases/latest
   Do not download "Source code": it does not contain the fonts.
2. Unzip it, then put fumi-green.css, fumi-blue.css and the fumi folder into
   ~/Library/Application Support/abnerworks.Typora/themes/
   If they are already there, replace those three items.
   Do not touch anything else in that folder.
3. When you are done, remind me to save my documents, restart Typora,
   and choose Fumi Green or Fumi Blue from the Themes menu.
```

To update later, send the same prompt again.

### By hand

1. Download the file named **`fumi-v*.zip`** from the [latest release](../../releases/latest). Do not use "Source code (zip)" or the green "Code" button: those do not contain the fonts.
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

This is Typora's own file for custom styles, so updating the theme does not overwrite it. On macOS 14 and earlier, only `--page-end` works.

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

<details>
<summary>Building from source</summary>

The repository does not include the font files. `scripts/fetch-fonts.sh` downloads them and builds the slanted versions. It needs `curl`, `unzip`, `tar`, and a Python with `fonttools` and `brotli`:

```bash
PYTHON=/path/to/python scripts/fetch-fonts.sh
```

The theme itself is in `theme/`. Comments in the source are in Chinese.

</details>

## License

The theme code is released under the [MIT License](LICENSE).

**The fonts are not covered by it.** Each keeps its own license: the SIL Open Font License 1.1 for all of them except the ornaments, which come from GNU FreeFont (GPL 3.0 or later, with the font exception). Sources, changes and full license texts are in [`theme/fumi/fonts/licenses`](theme/fumi/fonts/licenses/README.md).

## Thanks

To the makers of [LXGW WenKai](https://github.com/lxgw/LxgwWenKai), [Zhuque Fangsong](https://github.com/TrionesType/zhuque), [Klee One](https://github.com/fontworks-fonts/Klee), [Lora](https://github.com/cyrealtype/Lora-Cyrillic), [Maple Mono](https://github.com/subframe7536/maple-font) and [GNU FreeFont](https://www.gnu.org/software/freefont/).
