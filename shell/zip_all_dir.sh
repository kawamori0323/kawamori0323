# 対象ディレクトリ配下のフォルダを、全てZIP圧縮する。
# 圧縮後にフォルダは削除する
# フォルダを残したい場合は、 --keep をつける

zipall() {
  local keep=0
  local target_dir=""

  while [ "$#" -gt 0 ]; do
    case "$1" in
      -k|--keep)
        keep=1
        shift
        ;;
      --)
        shift
        break
        ;;
      -*)
        echo "不明なオプションです: $1" >&2
        return 1
        ;;
      *)
        if [ -z "$target_dir" ]; then
          target_dir="$1"
        else
          echo "引数が多すぎます: $1" >&2
          return 1
        fi
        shift
        ;;
    esac
  done

  [ "$#" -gt 0 ] && [ -z "$target_dir" ] && target_dir="$1"
  target_dir="${target_dir:-.}"

  if ! command -v zip >/dev/null 2>&1; then
    echo "zip コマンドが見つかりません。先にインストールしてください。" >&2
    return 1
  fi

  if [ ! -d "$target_dir" ]; then
    echo "ディレクトリが見つかりません: $target_dir" >&2
    return 1
  fi

  (
    cd -- "$target_dir" || exit 1

    for dir in */; do
      [ -d "$dir" ] || continue
      name="${dir%/}"
      zip_name="${name}.zip"

      if [ -e "$zip_name" ]; then
        echo "スキップ（既に存在）: $zip_name" >&2
        continue
      fi

      # 最初は安全のため echo 付きで確認し、問題なければ echo を外す
      if [ "$keep" -eq 1 ]; then
        echo "zip -r -- \"$zip_name\" \"$name\""
      else
        echo "zip -r -- \"$zip_name\" \"$name\" && rm -rf -- \"$name\""
      fi
    done
  )
}

