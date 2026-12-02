## ディレクトリ・ZIP名変換
## 対象ディレクトリ配下のZIPおよびディレクトリ名を、その名前に含まれる数値のみに変換する
## 番号はついているが、それ以外が統一されていない一覧を綺麗にナンバリングする
## 番号以外に数値を含む名前のものは、全て抜き出してくるため注意

renum() {
  local target_dir="${1:-.}"

  if [ ! -d "$target_dir" ]; then
    echo "ディレクトリが見つかりません: $target_dir" >&2
    return 1
  fi

  (
    cd -- "$target_dir" || exit 1

    for item in *; do
      [ -e "$item" ] || continue

      if [ -d "$item" ]; then
        num=$(printf '%s' "$item" | tr -cd '0-9')
        if [ -n "$num" ]; then
          new=$(printf '%02d' "$((10#$num))")
          [ "$item" != "$new" ] && echo mv -i -- "$item" "$new"
        fi
      elif [ -f "$item" ] && [[ "${item,,}" == *.zip ]]; then
        base="${item%.*}"
        ext="${item##*.}"
        num=$(printf '%s' "$base" | tr -cd '0-9')
        if [ -n "$num" ]; then
          new=$(printf '%02d.%s' "$((10#$num))" "$ext")
          [ "$item" != "$new" ] && echo mv -i -- "$item" "$new"
        fi
      fi
    done
  )
}

