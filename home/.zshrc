export PATH="$HOME/bin:/usr/local/bin:$PATH"
export ZSH="$HOME/.oh-my-zsh"
export TERM="xterm-256color"

ZSH_THEME=""
plugins=(
  git
  brew
  docker
  emoji
  node
  npm
  vagrant
  vi-mode
  vscode
  yarn
)

source "$ZSH/oh-my-zsh.sh"

eval "$(mise activate zsh)"
eval "$(starship init zsh)"
