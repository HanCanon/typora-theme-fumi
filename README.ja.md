# Fumi

[English](README.md) | [简体中文](README.zh-CN.md) | 日本語

古い手紙をイメージした、[Typora](https://typora.io) 用のダークテーマです。長時間の読み書きに向けて作りました。

名前は「文（ふみ）」から取りました。色あせた便箋、写本の顔料、昔の印刷物の飾り模様など、学者の机まわりをモチーフにしています。古風な趣は主に見出しに持たせ、本文は読みやすさを優先しています。

## 特長

- **2 種類のダーク配色**：Fumi Green（深緑）と Fumi Blue（濃紺）。ライト版はありません。
- **控えめな紙の質感**：本文と一緒にスクロールします。濃くする、固定する、消すこともできます。
- **日本語・中国語・英語の混在**：それぞれに合うフォントを選んでいます。フォントは配布ファイルに含まれているため、別途インストールする必要はありません。
- **統一されたデザイン**：アラート、コードブロック、表、数式、Mermaid の図、脚注、サイドバー、ソースコードモードまでスタイルを整えています。
- **設定**：紙の質感、本文の幅、主に使う言語を変えられます。

## 動作環境

macOS 専用です。Typora は 1.x の最新版に対応しています。古いバージョンの Typora では、一部が正しく動作しない場合があります。

macOS 26 以降を推奨します。macOS 版の Typora はシステムの WebKit で表示するため、古い macOS では一部の効果が使えません。

| macOS | 起こりうる問題 |
|---|---|
| 26 以降 | なし。すべての効果が使えます |
| 15 | 長い数式や幅の広い表の端がフェードせず、代わりにスクロールバーが常に表示されます。表の列を右隣の列へドラッグするとき、目安の線が出ません |
| 14 | 上記に加えて、[設定](#設定)のうち `--page-end` しか効かず、ほかは初期値のままになります |
| 13.1 以降の 13.x | 上記に加えて、インラインコード内の漢字とかなが小さめに表示されます |
| それより前 | 非対応です。枠線、背景色、紙の質感、図の線が表示されません |

Windows 版は対応予定です。

## インストール

### AI エージェントに任せる

Claude Code や Codex など、パソコンを操作できる AI エージェントに、次の文をコピーして渡してください。

```text
Typora のテーマ Fumi をこの Mac にインストールしてください。
1. https://github.com/HanCanon/typora-theme-fumi/releases/latest から、fumi-v*.zip という名前の配布ファイルをダウンロードする。Source code にはフォントが入っていないので使わない。
2. 展開して、fumi-green.css、fumi-blue.css、fumi フォルダーの 3 つを ~/Library/Application Support/abnerworks.Typora/themes/ に入れる。すでにある場合はこの 3 つだけを置き換え、ほかのファイルには触らない。
3. 終わったら、文書を保存して Typora を再起動し、「テーマ」メニューから Fumi Green か Fumi Blue を選ぶよう、私に知らせる。
```

更新するときも、同じ文を渡すだけです。

### 手動でインストールする

1. [Releases](../../releases) ページから **`fumi-v0.1.0.zip`** をダウンロードします。「Source code (zip)」や緑色の「Code」ボタンから入手したものには、フォントが入っていません。
2. Typora で **設定 → 表示 → テーマフォルダを開く** を選びます。
3. ZIP を展開し、`fumi-green.css`、`fumi-blue.css`、`fumi` フォルダーの 3 つをテーマフォルダーに移します。3 つとも同じ階層に置いてください。
4. Typora を終了して開き直し、**テーマ** メニューから **Fumi Green** または **Fumi Blue** を選びます。

日本語と中国語のフォントを丸ごと含むため、ファイルサイズは約 70 MB あります。

**更新**するときは、この 3 つを置き換えて Typora を再起動します。**アンインストール**するときは、3 つとも削除します。

主なスタイルをまとめて見るには、[`demo/demo.ja.md`](demo/demo.ja.md) を Typora で開いてください。インライン数式とダイアグラムは、**設定 → Markdown** で有効にしておく必要があります。

## 日本語で使う場合

初期設定では、漢字が中国語の字形で表示されます。日本語の字形（骨、直、認など）にするには、テーマフォルダーに `base.user.css` というファイルを作り、次のように書いて Typora を再起動してください。

```css
:root {
  --main-language: japanese;
}
```

本文、見出し、コード、数式、図の漢字とかなが、すべて Klee One で表示されます。この設定は macOS 15 以降で使えます。

## 設定

ほかの設定も、同じ `base.user.css` に書きます。すでにファイルがある場合は、そこに書き足してください。変更後は Typora の再起動が必要です。

```css
:root {
  --main-language: japanese;
  --texture-level: standard;
  --page-width: wide;
}
```

これは Typora が公式に用意しているカスタムスタイル用のファイルなので、テーマを更新しても上書きされません。

| 設定 | 値（先頭が初期値） | 内容 |
|---|---|---|
| `--main-language` | `chinese`、`japanese` | `japanese` にすると、漢字がすべて日本語の字形になります |
| `--texture-level` | `light`、`standard`、`heavy`、`grain`、`off` | 紙の質感の濃さ。`grain` は細かい紙目だけを残し、まだら模様を消します。`off` は無地です |
| `--texture-motion` | `scroll`、`still` | 紙の質感を本文と一緒に動かすか、固定するか |
| `--page-width` | `standard`、`wide`、`full` | 本文の幅。`full` はウィンドウに合わせて広がります |
| `--page-end` | `100vh`、または `50vh` などの長さ | 文末の余白。最後の行を上のほうまでスクロールできます |

文字の大きさは **設定 → 表示 → フォントサイズ** で変えられます。ページ全体が同じ比率で拡大・縮小されます。

## フィードバック

問題を見つけたら、[Issue](../../issues) でお知らせください。macOS と Typora のバージョンを書き、できればスクリーンショットを添えてください。

## ソースから使う

リポジトリにはフォントファイルが含まれていません。`scripts/fetch-fonts.sh` を実行すると、フォントをダウンロードし、斜体を生成します。`curl`、`unzip`、`tar` と、`fonttools` と `brotli` を入れた Python が必要です。

```bash
PYTHON=/path/to/python scripts/fetch-fonts.sh
```

テーマ本体は `theme/` フォルダーにあります。ソース内のコメントは中国語です。

## ライセンス

テーマのコードは [MIT License](LICENSE) で公開しています。

**フォントには適用されません。** フォントはそれぞれ元のライセンスに従います。飾り模様は GNU FreeFont（GPL 3.0 以降、フォント例外付き）、それ以外はすべて SIL Open Font License 1.1 です。入手元、変更点、ライセンス全文は [`theme/fumi/fonts/licenses`](theme/fumi/fonts/licenses/README.md) にあります。

## 謝辞

[LXGW WenKai](https://github.com/lxgw/LxgwWenKai)、[朱雀仿宋](https://github.com/TrionesType/zhuque)、[Klee One](https://github.com/fontworks-fonts/Klee)、[Lora](https://github.com/cyrealtype/Lora-Cyrillic)、[Maple Mono](https://github.com/subframe7536/maple-font)、[GNU FreeFont](https://www.gnu.org/software/freefont/) の作者の皆さまに感謝します。
