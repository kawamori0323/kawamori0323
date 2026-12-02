# よく使うエイリアスをここに記載
# カブりがあった場合は後勝ちになるので、注意すること！

# 必要なツールが存在しない場合は mise でインストール
# mise 自体のインストールは以下のコマンド
# curl -fsSL https://mise.run | sh && grep -q 'mise activate bash' ~/.bashrc || printf '\neval "$(~/.local/bin/mise activate bash)"\n' >> ~/.bashrc

alias ll='ls -l'
alias python='/usr/bin/python3'
alias vimbashrc='vim ~/.bashrc'
# renum 一覧ZIPとフォルダ名の数値化
# zipall 一覧フォルダを個別にZIP圧縮


# youtubeのDLコマンド
# ツール名を忘れやすいのでいっそ youtube にしてしまった
# ツールのインストールは mise use -g yt-dlp@latest
youtube() {
  yt-dlp "$@"
}

# チートシート的な、よく使うコマンドなどを見たい時に使うメモ
# CUI用のクイックビューとして一時保存。操作体験向上に利用する目的
memo() {
  local file="${MEMO_FILE:-$HOME/shell/memo.txt}"

  if [ ! -f "$file" ]; then
    echo "警告: $file が見つかりません。" >&2
    return 1
  fi

  if [ -t 1 ]; then
    awk '
      /^#/ {
        printf "\033[36m%s\033[0m\n", $0
        next
      }
      { print }
    ' -- "$file"
  else
    cat -- "$file"
  fi
}
# メモの編集もすぐに出来るように edit コマンドを用意
memoe() {
  local file="${MEMO_FILE:-$HOME/shell/memo.txt}"
  local editor="${EDITOR:-vim}"
  local dir
  dir="$(dirname -- "$file")"

  if [ ! -d "$dir" ]; then
    mkdir -p -- "$dir" || return 1
  fi

  if [ ! -e "$file" ]; then
    : > "$file" || return 1
  elif [ ! -f "$file" ]; then
    echo "警告: $file は通常ファイルではありません。" >&2
    return 1
  fi

  "$editor" -- "$file"
}
