alias breload="source ~/.bashrc && echo '.bashrc reloaded!'"
alias brcedit="nvim ~/.dotfiles/bash/.bashrc && breload"
alias baedit="nvim ~/.dotfiles/bash/.config/bash/bash_aliases.sh && breload"

alias v="nvim"

alias yeet="rm -rfi"

alias ..="z .."
alias cd="z"

alias files="xdg-open"
alias ppath='echo "$PATH" | tr ":" "\n" | sort'

alias lg="lazygit"

alias wt="git worktree"

alias gitundo='git reset --soft HEAD~1 && echo "Last commit undone, changes are staged"'

alias sl=ls
alias ls="eza --icons=auto"
alias l="ls -1"
alias lsc="clear && l"
alias la="ls -al"
alias ll="ls -l"
alias lt="ls --tree --level=2"

alias tls="tmux ls"
alias tns="tmux new -s"
alias tas="tmux a -t"
alias tks="confirm tmux kill-session -t"

alias h="herdr"
alias has="herdr session attach"

alias pythonheretoo='export PYTHONPATH=$PYTHONPATH:.' # Add current dir to path

alias py="python"

alias weather="curl wttr.in"
alias hl="rg --passthru"
