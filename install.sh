#!/usr/bin/env bash
set -euo pipefail

readonly DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_dotfile() {
  local source_path="$DOTFILES_DIR/$1"
  local target_path="$2"
  mkdir -p "$(dirname "$target_path")"
  ln -sf "$source_path" "$target_path"
  echo "$target_path -> $source_path"
}

if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

brew bundle --file="$DOTFILES_DIR/Brewfile"

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

if [[ ! -d "$HOME/.zsh/pure" ]]; then
  git clone --depth 1 https://github.com/sindresorhus/pure.git "$HOME/.zsh/pure"
fi

mkdir -p "$HOME/.nvm"

if [[ ! -d "$HOME/.nvm/versions/node" ]]; then
  NVM_DIR="$HOME/.nvm" bash -c 'source "$(brew --prefix nvm)/nvm.sh" && nvm install --lts'
fi

link_dotfile ghostty/config              "$HOME/Library/Application Support/com.mitchellh.ghostty/config"
link_dotfile git/.gitconfig              "$HOME/.gitconfig"
link_dotfile git/.gitignore_global       "$HOME/.gitignore_global"
link_dotfile mos/com.caldis.Mos.plist    "$HOME/Library/Preferences/com.caldis.Mos.plist"
link_dotfile skhd/.skhdrc                "$HOME/.skhdrc"
link_dotfile tmux/.tmux.conf             "$HOME/.tmux.conf"
link_dotfile vim/.vimrc                  "$HOME/.vimrc"
link_dotfile vscode/settings.json        "$HOME/Library/Application Support/Code/User/settings.json"
link_dotfile yabai/.yabairc              "$HOME/.yabairc"
link_dotfile zsh/.zprofile               "$HOME/.zprofile"
link_dotfile zsh/.zshrc                  "$HOME/.zshrc"
