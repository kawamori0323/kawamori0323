# コマンドプロンプトの表記を制御する


# --- Git branch ---
parse_git_branch() {
  git branch 2>/dev/null | sed -n '/\*/s/^\* //p'
}

# --- Prompt builder ---
set_prompt() {
  # パス長（~ 換算）
  local path="${PWD/#$HOME/\~}"
  local path_len=${#path}

  # 色定義（256色）
  local USER_COLOR="\[\e[38;5;147m\]"   # 淡い紫（青寄り）
  local ROOT_COLOR="\[\e[38;5;201m\]"   # ビビッド（root）
  local PATH_COLOR="\[\e[38;5;151m\]"   # 淡い緑
  local GIT_COLOR="\[\e[38;5;25m\]"     # 暗めの青
  local RESET="\[\e[0m\]"

  # ユーザー表示（root 判定）
  local user_disp="${USER:0:4}"
  local user_color="$USER_COLOR"
  local prompt_char="$ "

  if [ "$EUID" -eq 0 ]; then
    user_disp="ROOT"
    user_color="$ROOT_COLOR"
    prompt_char="# "
  fi

  # Git
  local git_branch="$(parse_git_branch)"
  [ -n "$git_branch" ] && git_branch=" ${GIT_COLOR}${git_branch}${RESET}"

  # 改行制御
  if [ "$path_len" -le 30 ]; then
    PS1="${user_color}${user_disp}${RESET} ${PATH_COLOR}${path}${RESET}${git_branch} ${prompt_char}"
  else
    PS1="${user_color}${user_disp}${RESET} ${PATH_COLOR}${path}${RESET}${git_branch}\n${prompt_char}"
  fi
}
PROMPT_COMMAND=set_prompt
```

