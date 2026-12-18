# tex_to_svg

LaTeX（LuaLaTeX）で描いた数式や図を svg ファイルに書き出すための macOS 向けの作業フォルダです。以下の記事を参考に、出力用 tex ファイル `main.tex` と出力を実行するシェル `build.sh` を内包したパッケージを作成しました。本フォルダ・スクリプト群の作成にあたっては Claude の支援を受けています。\
参考: https://zenn.dev/kuroyei/articles/03757ac3ca0afc

## 構成
- `main.tex` ：出力用の親ファイルです。必要なパッケージを読み込み、`\input{*.tex}` を入力として受け取ります。
- `*.tex`    ：目的の数式や図を記述する tex ファイルです。`sample.tex` を書き換えるか、それに倣ってユーザが作成してください。
- `build.sh` ：`lualatex` を実行し `pdftocairo` を通して `svg/*.svg` に保存します。
- `svg/`     ：svg ファイルの出力先フォルダです。

## 必要な環境
本フォルダ・スクリプト群は macOS での動作を想定しています。

| 用途 | ツール | 入手方法 |
|-----|-----|-----|
| LaTeX による組版 | MacTeX（エンジンは`lualatex`を使用のこと） | `brew install --cask mactex` |
| PDF → SVG 変換 | `pdftocairo` | `brew install poppler` |

## 使用方法
```sh
./build.sh             # 方法1：main.tex にあらかじめ記述した \input 先をビルド
./build.sh sample.tex  # 方法2：main.tex の \input 先を書き換えることで、任意の tex ファイルをビルド
```