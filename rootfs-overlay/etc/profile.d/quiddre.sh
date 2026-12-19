# Quiddre VEK OS shell 环境
[ -n "$PS1" ] || return 0

PS1='\[\e[38;5;39m\]quiddre\[\e[38;5;244m\]@\[\e[38;5;45m\]\h\[\e[0m\] \[\e[38;5;111m\]\w\[\e[0m\] \[\e[38;5;39m\]>\[\e[0m\] '

alias ll='ls -alF --color=auto'
alias la='ls -A --color=auto'
alias l='ls -CF --color=auto'
alias grep='grep --color=auto'
alias q='quiddre'
alias neofetch='qinfo'
alias sysinfo='qinfo'

export EDITOR=nano
export HISTSIZE=5000
export HISTFILESIZE=10000
export PS2='> '

case "$TERM" in
  xterm*|screen*|tmux*|linux)
    export LS_COLORS="${LS_COLORS}di=1;38;5;39:ln=38;5;45:"
    ;;
esac
