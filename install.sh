#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VSCODE_CLI="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"

link_dotfile() {
  local source_path="$DOTFILES_DIR/$1"
  local target_path="$2"
  mkdir -p "$(dirname "$target_path")"
  if [[ -e "$target_path" && ! -L "$target_path" ]]; then
    mv "$target_path" "$target_path.bak"
    echo "$target_path backed up to $target_path.bak"
  fi
  ln -sf "$source_path" "$target_path"
  echo "$target_path -> $source_path"
}

link_dotfile ghostty/config        "$HOME/Library/Application Support/com.mitchellh.ghostty/config"
link_dotfile git/.gitconfig        "$HOME/.gitconfig"
link_dotfile git/.gitignore_global "$HOME/.gitignore_global"
link_dotfile skhd/.skhdrc          "$HOME/.skhdrc"
link_dotfile tmux/.tmux.conf       "$HOME/.tmux.conf"
link_dotfile vim/.vimrc            "$HOME/.vimrc"
link_dotfile vscode/settings.json  "$HOME/Library/Application Support/Code/User/settings.json"
link_dotfile yabai/.yabairc        "$HOME/.yabairc"
link_dotfile zsh/.zprofile         "$HOME/.zprofile"
link_dotfile zsh/.zshrc            "$HOME/.zshrc"

for profile in "$HOME/Library/Application Support/zen/Profiles/"*"(release)"; do
  if [[ -d "$profile" ]]; then
    link_dotfile zen/user.js "$profile/user.js"
  fi
done

if [[ ! -x /opt/homebrew/bin/brew ]]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle --file="$DOTFILES_DIR/Brewfile"

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

if [[ ! -d "$HOME/.nvm/versions/node" ]]; then
  bash -c 'source /opt/homebrew/opt/nvm/nvm.sh && nvm install --lts'
fi

uv python install --default

if [[ -x "$VSCODE_CLI" ]]; then
  xargs -n 1 "$VSCODE_CLI" --install-extension < "$DOTFILES_DIR/vscode/extensions.txt"
fi

yabai --start-service
skhd --start-service
