confirm() {
  echo -n "Do you want to run $*? [N/y] "
  read -r REPLY
  if [[ "$REPLY" == "y" || "$REPLY" == "Y" ]]; then
    "$@"
  else
    echo "Canceled by user"
  fi
}

notifyme() {
  local start=$SECONDS
  "$@"
  local rc=$? dur=$((SECONDS - start))
  [ $rc -eq 0 ] &&
    notify-send -i emblem-ok-symbolic -a "Task done" "Duration: ${dur}s" "$*" ||
    notify-send -i dialog-error -u critical -a "Task failed" "Exit code $rc, duration: ${dur}s" "$*"
  return $rc
}

cdr() {
  local root
  root=$(git rev-parse --show-toplevel) && cd "$root"
}

function gcp() {
  if [[ -z "$1" ]]; then
    echo "Usage: gcp <commit message>"
    return 1
  fi
  git add . && git commit -m "$1" && git push
}

function port() {
  lsof -i :"$1"
}

function ports() {
  lsof -i -P -n | grep LISTEN
}

function prettify-json() {
  if [[ -z "$1" ]]; then
    echo "Usage: prettify-json <file>"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo "Error: file '$1' not found"
    return 1
  fi
  jq . "$1" | sponge "$1"
}

tldrsearch() {
  local selection
  selection=$(
    tldr -l | fzf \
      --prompt='tldr> ' \
      --height=80% \
      --layout=reverse \
      --border=none \
      --preview-window='right:70%,nowrap' \
      --preview 'tldr {+} | bat -l markdown --color=always --paging=never --style=plain'
  ) || return
  [[ -n $selection ]] && tldr "$selection"
}

mansearch() {
  local selection
  selection=$(
    man -k . | fzf \
      --prompt='Man Pages> ' \
      --height=80% \
      --layout=reverse \
      --preview-window='right:70%,nowrap' \
      --preview 'man $(awk "{print substr(\$1,2)}" <<< "{}") | bat -l Manpage --color=always --paging=never --style=plain'
  ) || return

  [[ -n $selection ]] && man "$(awk '{print substr($1,2)}' <<<"$selection")"
}

#NOTE: override the default opening of nvim to stop me from opening file that don't exist
nvim() {
  local arg file
  # An option's value (-c <cmd>) looks just like a file name, so only check calls without options.
  for arg in "$@"; do
    if [[ "$arg" == [-+]* ]]; then
      command nvim "$@"
      return
    fi
  done
  for file in "$@"; do
    if [ ! -e "$file" ]; then
      echo "nvim: $file does not exist" >&2
      return 1
    fi
  done
  command nvim "$@"
}
