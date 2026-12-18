#!/usr/bin/env bash
# main.tex の \input{*.tex} を入力として受け取り、*.svg を出力する
set -euo pipefail
# 引数のパスを実行場所基準で解釈するため cd する前に絶対パスへ変換する
if [[ $# -ge 1 ]]; then
  f="$1"; [[ "$f" == *.tex ]] || f="${f}.tex"   # 拡張子を省略してもよい
  [[ -f "$f" ]] || { echo "file not found: $f" >&2; exit 1; }
  target="$(cd "$(dirname "$f")" && pwd)/$(basename "${f%.tex}")"
fi

cd "$(dirname "$0")"
here="$(pwd)"

# build.sh と同一フォルダ以下のファイルの場合、相対パスに変更
if [[ -n "${target:-}" && "$target" == "$here/"* ]]; then
  target="${target#"$here/"}"
fi

if [[ -n "${target:-}" ]]; then
  sed -i.bak -E "s|\\\\input\{[^}]*\}|\\\\input{${target}.tex}|" main.tex && rm -f main.tex.bak
fi

name="$(sed -nE 's/^[^%]*\\input\{([^}]*)\.tex\}.*/\1/p' main.tex | head -n1)"
[[ -n "$name" ]] || { echo "\\input{...tex} is not found in main.tex " >&2; exit 1; }
name="$(basename "$name")"

lualatex -interaction=nonstopmode -halt-on-error main.tex >/dev/null \
  || { echo "lualatex ERROR: Check main.log " >&2; exit 1; }
pdftocairo -svg main.pdf main.svg
mkdir -p svg
mv main.svg "svg/${name}.svg"
rm -f main.aux main.log main.pdf
echo "→ svg/${name}.svg"
