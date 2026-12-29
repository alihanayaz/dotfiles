# dotfiles

My macOS setup.

## Contents

| Path       | Contents                           |
| ---------- | ---------------------------------- |
| `Brewfile` | Homebrew packages and fonts        |
| `assets/`  | Desktop wallpapers                 |
| `ghostty/` | Ghostty config                     |
| `git/`     | Git config and global ignore rules |
| `skhd/`    | Hotkeys for yabai                  |
| `tmux/`    | tmux config                        |
| `vim/`     | Vim config                         |
| `vscode/`  | VS Code settings and extensions    |
| `yabai/`   | yabai config                       |
| `zen/`     | Zen settings and extensions        |
| `zsh/`     | zsh config with oh-my-zsh and Pure |

## Install

1. Install the Xcode Command Line Tools:

   ```sh
   xcode-select --install
   ```

2. Install these apps, which are not in the `Brewfile`:
   - [Ghostty](https://ghostty.org)
   - [OrbStack](https://orbstack.dev)
   - [Visual Studio Code](https://code.visualstudio.com)
   - [Zen](https://zen-browser.app)

3. Clone the repo and run the install script:

   ```sh
   git clone https://github.com/alihanayaz/dotfiles.git ~/dotfiles
   ~/dotfiles/install.sh
   ```

4. Open a new terminal window to load the zsh config.

5. Allow yabai and skhd in **System Settings → Privacy & Security → Accessibility**, then restart them:

   ```sh
   yabai --restart-service
   skhd --restart-service
   ```

6. Install the Zen extensions in `zen/extensions.txt`.

## What `install.sh` does

1. Symlinks each config file into `$HOME`. Existing files are moved to `<name>.bak` first. The Zen settings are linked only if Zen has been opened once.
2. Installs Homebrew and the packages in `Brewfile`.
3. Installs oh-my-zsh, the latest Node.js LTS with nvm, and the latest Python with uv.
4. Installs the VS Code extensions in `vscode/extensions.txt`, if VS Code is installed.
5. Starts yabai and skhd.

It is safe to run again.
