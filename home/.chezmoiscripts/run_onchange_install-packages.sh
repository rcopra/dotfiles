#!/bin/bash
# vim: set ft=bash:

set -euo pipefail

if [[ "$(uname)" != "Darwin" ]]; then
    echo "==> Skipping macOS package installation (not macOS)"
    exit 0
fi

echo "==> Installing packages for macOS"

# Homebrew's installer also installs the Xcode Command Line Tools, which
# provide the make/cc/unzip that Neovim plugin builds and Mason rely on.
if ! command -v brew &>/dev/null; then
    echo "==> Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

echo "==> Installing CLI tools..."
brew install \
    git \
    git-delta \
    gh \
    fzf \
    eza \
    zoxide \
    ripgrep \
    fd \
    bat \
    jq \
    direnv \
    rainfrog

echo "==> Installing zsh plugins..."
brew install \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    zsh-history-substring-search \
    forgit \
    powerlevel10k

echo "==> Installing Neovim and kickstart.nvim dependencies..."
# tree-sitter-cli: nvim-treesitter (main branch) compiles parsers with it
# node@24: Mason's npm tools (pyright, tsc, eslint, prettier, sql-formatter);
#   keg-only LTS, PATH-wired in dot_zshrc
# go: Mason builds gopls, goimports and delve with it
# uv: Python tooling (Mason builds ruff's venv with the CLT's python3)
# ripgrep/fd (above) back Telescope's search
brew install neovim tree-sitter-cli node@24 go uv

# The config lives in its own repo, not chezmoi. Clone over HTTPS (works before
# SSH keys exist) and push over SSH. Plugins and Mason tools install on first launch.
if [[ ! -d "$HOME/.config/nvim" ]]; then
    echo "==> Cloning kickstart.nvim config..."
    git clone https://github.com/rcopra/kickstart.nvim.git "$HOME/.config/nvim"
    git -C "$HOME/.config/nvim" remote set-url --push origin git@github.com:rcopra/kickstart.nvim.git
fi

echo "==> Installing Clojure toolchain..."
# The Clojure CLI needs a java on PATH (only Leiningen pulls in its own JDK).
# Skip if one is already installed, e.g. a version the team pins.
/usr/libexec/java_home &>/dev/null || brew install --cask temurin
# Clojure CLI (official clojure/tools tap; core's `clojure` conflicts with it),
# Leiningen for lein projects, and clojure-lsp as the native build from its own
# tap (core's runs the jar on a JVM). Homebrew 7 requires trusting third-party taps.
brew tap clojure/tools
brew trust --formula clojure/tools/clojure
brew tap clojure-lsp/brew
brew trust --formula clojure-lsp/brew/clojure-lsp-native
brew install clojure/tools/clojure leiningen clojure-lsp/brew/clojure-lsp-native
# lein repl fails ("Permission denied ... ~/.lein/repl-port") when this is missing
mkdir -p "$HOME/.lein"

echo "==> Installing applications..."
# NOTE: Rex and Ghostty are installed manually (direct .app), not via brew
# OmniWM (tiling WM) from its author's tap
brew install --cask barutsrb/tap/omniwm
# Karabiner: caps->Hyper-3 + option-lazy, built-in keyboard only — must ignore
# the ZMK dongle (it reorders ZMK mod-morph HID reports). Installer needs sudo.
brew install --cask karabiner-elements
# Hammerspoon: hyper app launchers + OmniWM workspace move-follow (~/.hammerspoon)
brew install --cask hammerspoon

echo "==> Installing fonts..."
brew install --cask font-meslo-lg-nerd-font
brew install --cask font-fira-code-nerd-font
brew install --cask font-symbols-only-nerd-font

echo "==> Package installation complete!"
