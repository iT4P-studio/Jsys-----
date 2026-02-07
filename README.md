# ビデオカメラ設定講習レジュメ（LaTeX）

このディレクトリには、講習用レジュメの雛形とPDF出力のための最小構成を用意しています。

## ファイル構成

- `main.tex` : レジュメ本文の雛形
- `.latexmkrc` : `latexmk` のビルド設定（upLaTeX + dvipdfmx + `build/` 出力）
- `Makefile` : ビルド/監視/クリーン用コマンド
- `scripts/setup-macos.sh` : macOS 向けセットアップ補助スクリプト

## クイックスタート

1. TeX環境を用意（未導入の場合は次章）
2. 依存確認

```bash
make doctor
```

3. PDFを書き出し

```bash
make pdf
```

生成物: `build/main.pdf`

4. 編集しながら自動再ビルド

```bash
make watch
```

## macOS 環境構築

### 方式A: スクリプトで導入（推奨）

```bash
./scripts/setup-macos.sh
```

### 方式B: 手動

```bash
brew install --cask mactex-no-gui
export PATH="/Library/TeX/texbin:$PATH"
sudo tlmgr update --self
sudo tlmgr install latexmk collection-langjapanese
```

## 編集ポイント

- タイトル・講師名・日付: `main.tex` 冒頭
- 講習内容: 各セクション（目的/設定フロー/失敗例/チェックリスト）
- 配布先URL: `8. 参考リンク` のURL
