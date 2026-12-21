export LANG=en_US.UTF-8
typeset -U PATH path

eval "$(/opt/homebrew/bin/brew shellenv zsh)"
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
