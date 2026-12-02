#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/kawamori0323/kawamori0323.git"
BRANCH="main"
TARGET_DIR="$HOME/shell"
BASHRC="$HOME/.bashrc"
SNIPPET_MARKER="# >>> custom shell functions (~/shell) >>>"
SNIPPET_BLOCK='
# >>> custom shell functions (~/shell) >>>
for f in "$HOME"/shell/*.sh; do
  [ -r "$f" ] && . "$f"
done
# <<< custom shell functions (~/shell) <<<'

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "必要なコマンドが見つかりません: $1" >&2
    exit 1
  fi
}

need_cmd git
need_cmd mktemp

TMP_DIR="$(mktemp -d)"
cleanup() {
  rm -rf -- "$TMP_DIR"
}
trap cleanup EXIT

echo "1. shell ディレクトリを取得中..."
git clone --filter=blob:none --no-checkout "$REPO_URL" "$TMP_DIR/repo"
git -C "$TMP_DIR/repo" sparse-checkout init --cone
git -C "$TMP_DIR/repo" sparse-checkout set shell
git -C "$TMP_DIR/repo" checkout "$BRANCH"

if [ ! -d "$TMP_DIR/repo/shell" ]; then
  echo "リポジトリ内に shell ディレクトリが見つかりませんでした。" >&2
  exit 1
fi

if [ -e "$TARGET_DIR" ]; then
  BACKUP_DIR="${TARGET_DIR}.bak.$(date +%Y%m%d%H%M%S)"
  echo "既存の $TARGET_DIR を $BACKUP_DIR に退避します..."
  mv -- "$TARGET_DIR" "$BACKUP_DIR"
fi

echo "2. $TARGET_DIR に配置中..."
mv -- "$TMP_DIR/repo/shell" "$TARGET_DIR"

echo "3. $BASHRC に読み込み設定を反映中..."
touch -- "$BASHRC"
if grep -Fq "$SNIPPET_MARKER" "$BASHRC"; then
  echo "$BASHRC には既に読み込み設定があります（スキップ）。"
else
  printf '%s\n' "$SNIPPET_BLOCK" >> "$BASHRC"
  echo "$BASHRC に読み込み設定を追加しました。"
fi

echo "完了しました。現在のシェルへ反映するには以下を実行してください:"
echo "  source ~/.bashrc"

