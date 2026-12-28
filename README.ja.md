<h1 align="center">Fumi</h1>

<p align="center">古い手紙をイメージした、<a href="https://typora.io">Typora</a> 用のダークテーマです。<br>長時間の読み書きに向けて作りました。</p>

<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  日本語
</p>

<p align="center">
  <a href="../../releases/latest"><strong>ダウンロード</strong></a> ·
  <a href="#インストール">インストール</a> ·
  <a href="#設定">設定</a>
</p>

<p align="center">
  <img src="images/header.ja.webp" alt="Fumi、Typora 用のダークテーマ：Fumi Green と Fumi Blue で組んだ二通の手紙">
</p>

名前は、手紙を意味する古い言葉「文（ふみ）」から取りました。古風な趣は主に見出しに持たせ、本文は読みやすさを優先しています。

- 同じデザインを共有する 2 つのダーク配色。ライト版はありません。
- 日本語、中国語、英語、コード用のフォントを同梱。漢字を[日本語の字形](#日本語で使う場合)で表示できます。
- 表、コード、アラート、数式、図、脚注、サイドバー、ソースコードモードのスタイルも整えています。
- 紙の質感、本文の幅、主に使う言語は[設定](#設定)で変えられます。

## 2 つの配色

どちらも **テーマ** メニューから選べます。迷ったら、まず Fumi Green（深緑）をお試しください。

![Fumi Green（深緑）：アウトライン、見出し、本文、リストを表示した Typora のウィンドウ](images/green.ja.webp)

![Fumi Blue（濃紺）：数式と Python のコードを表示した Typora のウィンドウ](images/blue.ja.webp)

## 細部

### フォント

日本語のかなは Klee One、中国語は LXGW WenKai、英語は Lora で表示します。コードには Maple Mono を使っています。

![三枚の紙片：中国語は LXGW WenKai、日本語は Klee One、英語は Lora](images/fonts.ja.webp)

### 紙の質感

紙の質感は本文と一緒にスクロールします。初期設定は淡い状態で、濃くする、固定する、消すこともできます。

![同じページの紙の質感 4 段階：なし、淡い（既定）、標準、濃い](images/paper.ja.webp)

### コードとアラート

コードブロック、引用、アラートの枠は共通です。5 種類のアラートは、それぞれ色が違います。

![コードブロックと 5 種類のアラート：Tip、Note、Important、Warning、Caution](images/blocks.ja.webp)

### 表・数式・図

表、数式、Mermaid の図にも、本文と同じフォントと色を使っています。

![Fumi Blue での表、フローチャート、数式](images/charts.ja.webp)

## 動作環境

macOS 13.1 以降と、Typora 1.x の最新版が必要です。古い macOS では一部の効果が使えないため、macOS 26 以降を推奨します。Windows 版は対応予定です。

<details>
<summary>古い macOS で使えない効果</summary>

macOS 版の Typora はシステムの WebKit で表示するため、古い macOS では一部の効果が使えません。古いバージョンの Typora では、一部が正しく動作しない場合があります。

| macOS | 起こりうる問題 |
|---|---|
| 26 以降 | なし。すべての効果が使えます |
| 15 | 長い数式や幅の広い表の端がフェードせず、代わりにスクロールバーが常に表示されます。表の列を右隣の列へドラッグするとき、目安の線が出ません。幅の広い表を右へスクロールすると、行をドラッグするハンドルが表の左外にずれます |
| 14 | 上記に加えて、[設定](#設定)のうち `--page-end` しか効かず、ほかは初期値のままになります |
| 13.1 以降の 13.x | 上記に加えて、インラインコード内の漢字とかなが小さめに表示されます |
| それより前 | 非対応です。枠線、背景色、紙の質感、図の線が表示されません |

</details>

## インストール

### AI エージェントに任せる

Claude Code や Codex など、パソコンを操作できる AI エージェントに、次の文をコピーして渡してください。

```text
Typora のテーマ Fumi をこの Mac にインストールしてください。

1. 次のページから、fumi-v*.zip という名前の配布ファイルをダウンロードする。
   https://github.com/HanCanon/typora-theme-fumi/releases/latest
   Source code にはフォントが入っていないので使わない。
2. 展開して、fumi-green.css、fumi-blue.css、fumi フォルダーの 3 つを
   次の場所に入れる。
   ~/Library/Application Support/abnerworks.Typora/themes/
   すでにある場合は、この 3 つだけを置き換える。
3. 漢字を日本語の字形で表示するため、同じ場所の base.user.css に
   :root { --main-language: japanese; } を書く。
   ファイルがなければ作り、すでにあれば元の内容を残して書き足す。
   同じ設定がすでにあれば、何もしない。
4. ほかのファイルには触らない。
5. 終わったら、文書を保存して Typora を再起動し、「テーマ」メニューから
   Fumi Green か Fumi Blue を選ぶよう、私に知らせる。
```

更新するときも、同じ文を渡すだけです。

### 手動でインストールする

1. [最新版のページ](../../releases/latest)から、**`fumi-v*.zip`** という名前のファイルをダウンロードします。「Source code (zip)」や緑色の「Code」ボタンから入手したものには、フォントが入っていません。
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

これは Typora が公式に用意しているカスタムスタイル用のファイルなので、テーマを更新しても上書きされません。macOS 14 以前では `--page-end` だけが有効です。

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

<details>
<summary>ソースから使う</summary>

リポジトリにはフォントファイルが含まれていません。`scripts/fetch-fonts.sh` を実行すると、フォントをダウンロードし、斜体を生成します。`curl`、`unzip`、`tar` と、`fonttools` と `brotli` を入れた Python が必要です。

```bash
PYTHON=/path/to/python scripts/fetch-fonts.sh
```

テーマ本体は `theme/` フォルダーにあります。ソース内のコメントは中国語です。

</details>

## ライセンス

テーマのコードは [MIT License](LICENSE) で公開しています。

**フォントには適用されません。** フォントはそれぞれ元のライセンスに従います。飾り模様は GNU FreeFont（GPL 3.0 以降、フォント例外付き）、それ以外はすべて SIL Open Font License 1.1 です。入手元、変更点、ライセンス全文は [`theme/fumi/fonts/licenses`](theme/fumi/fonts/licenses/README.md) にあります。

## 謝辞

[LXGW WenKai](https://github.com/lxgw/LxgwWenKai)、[朱雀仿宋](https://github.com/TrionesType/zhuque)、[Klee One](https://github.com/fontworks-fonts/Klee)、[Lora](https://github.com/cyrealtype/Lora-Cyrillic)、[Maple Mono](https://github.com/subframe7536/maple-font)、[GNU FreeFont](https://www.gnu.org/software/freefont/) の作者の皆さまに感謝します。
