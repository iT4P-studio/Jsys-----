#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew が見つかりません。先に Homebrew をインストールしてください。"
  exit 1
fi

echo "MacTeX (GUIなし) をインストールします..."
brew install --cask mactex-no-gui

TEXBIN="/Library/TeX/texbin"
if [ -d "${TEXBIN}" ]; then
  echo "TeX実行パス: ${TEXBIN}"
  echo "必要ならシェル設定に以下を追加してください:"
  echo "export PATH=\"${TEXBIN}:\$PATH\""
fi

if [ -x "${TEXBIN}/tlmgr" ]; then
  echo "TeX Live Manager で主要パッケージを更新します..."
  sudo "${TEXBIN}/tlmgr" update --self
  sudo "${TEXBIN}/tlmgr" install latexmk collection-langjapanese
fi

echo "セットアップ完了。次に 'make doctor' と 'make pdf' を実行してください。"
