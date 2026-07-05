#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'

# ── Kitty window title ──
if [[ "$TERM" == xterm-kitty ]]; then
  PROMPT_COMMAND='echo -ne "\033]0; ➤  ${USER}@void  ·  ${PWD##*/}\007"'
fi

# ── Starship prompt ──
command -v starship &>/dev/null && eval "$(starship init bash)"

# NPM global bin (added by Qwen Code installer)
export PATH="$HOME/.npm-global/bin:$PATH"
