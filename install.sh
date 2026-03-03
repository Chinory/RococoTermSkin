#!/usr/bin/env bash
set -euo pipefail

# ── RococoTermSkin installer ────────────────────────────────────
# One-click deployment of zsh + p10k + tmux + iTerm2 configs.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_SUFFIX=".bak.$(date +%Y%m%d%H%M%S)"

green()  { printf '\033[32m%s\033[0m\n' "$*"; }
yellow() { printf '\033[33m%s\033[0m\n' "$*"; }
red()    { printf '\033[31m%s\033[0m\n' "$*"; }

summary=()

backup_if_exists() {
  local target="$1"
  if [[ -e "$target" && ! -L "$target" ]]; then
    mv "$target" "${target}${BACKUP_SUFFIX}"
    summary+=("Backed up $target -> ${target}${BACKUP_SUFFIX}")
  elif [[ -L "$target" ]]; then
    rm "$target"
    summary+=("Removed old symlink $target")
  fi
}

symlink() {
  local src="$1" dst="$2"
  backup_if_exists "$dst"
  ln -s "$src" "$dst"
  summary+=("Symlinked $dst -> $src")
}

# ── 1. Prerequisites ───────────────────────────────────────────

green "Checking prerequisites..."

if ! command -v git &>/dev/null; then
  red "git is required but not installed. Aborting."
  exit 1
fi

if ! command -v zsh &>/dev/null; then
  red "zsh is required but not installed. Aborting."
  exit 1
fi

# ── 2. Oh My Zsh ──────────────────────────────────────────────

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  green "Installing Oh My Zsh..."
  git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
  summary+=("Installed Oh My Zsh")
else
  yellow "Oh My Zsh already installed, skipping."
fi

# ── 3. Powerlevel10k ──────────────────────────────────────────

P10K_DIR="$HOME/.oh-my-zsh/custom/themes/powerlevel10k"
if [[ ! -d "$P10K_DIR" ]]; then
  green "Installing Powerlevel10k..."
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
  summary+=("Installed Powerlevel10k")
else
  yellow "Powerlevel10k already installed, skipping."
fi

# ── 4. Oh My Tmux (gpakosz/.tmux) ─────────────────────────────

if [[ ! -d "$HOME/.tmux" ]]; then
  green "Installing Oh My Tmux..."
  git clone --depth=1 https://github.com/gpakosz/.tmux.git "$HOME/.tmux"
  ln -s "$HOME/.tmux/.tmux.conf" "$HOME/.tmux.conf" 2>/dev/null || true
  summary+=("Installed Oh My Tmux")
else
  yellow "Oh My Tmux already installed, skipping."
  # Ensure the base .tmux.conf symlink exists
  if [[ ! -e "$HOME/.tmux.conf" ]]; then
    ln -s "$HOME/.tmux/.tmux.conf" "$HOME/.tmux.conf"
    summary+=("Restored ~/.tmux.conf symlink")
  fi
fi

# ── 5. TPM (Tmux Plugin Manager) ──────────────────────────────

TPM_DIR="$HOME/.tmux/plugins/tpm"
if [[ ! -d "$TPM_DIR" ]]; then
  green "Installing TPM..."
  git clone --depth=1 https://github.com/tmux-plugins/tpm "$TPM_DIR"
  summary+=("Installed TPM")
else
  yellow "TPM already installed, skipping."
fi

# ── 6. Symlink config files ───────────────────────────────────

green "Linking config files..."

symlink "$SCRIPT_DIR/zsh/.zshrc"              "$HOME/.zshrc"
symlink "$SCRIPT_DIR/p10k/.p10k.zsh"          "$HOME/.p10k.zsh"
symlink "$SCRIPT_DIR/tmux/.tmux.conf.local"   "$HOME/.tmux.conf.local"

# ── 7. iTerm2 Dynamic Profiles ────────────────────────────────

ITERM_DYN_DIR="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
if [[ -d "$HOME/Library/Application Support/iTerm2" ]] || [[ "$(uname)" == "Darwin" ]]; then
  mkdir -p "$ITERM_DYN_DIR"
  cp "$SCRIPT_DIR/iterm2/profiles.json" "$ITERM_DYN_DIR/RococoTermSkin.json"
  summary+=("Deployed iTerm2 dynamic profiles to $ITERM_DYN_DIR/RococoTermSkin.json")
else
  yellow "iTerm2 not detected, skipping dynamic profiles."
fi

# ── 8. Machine-local zshrc ────────────────────────────────────

if [[ ! -f "$HOME/.zshrc.local" ]]; then
  cp "$SCRIPT_DIR/zsh/.zshrc.local.example" "$HOME/.zshrc.local"
  summary+=("Created ~/.zshrc.local from template (edit with your local settings)")
else
  yellow "~/.zshrc.local already exists, not overwriting."
fi

# ── Done ──────────────────────────────────────────────────────

echo ""
green "=== RococoTermSkin installed ==="
echo ""
for msg in "${summary[@]}"; do
  echo "  $msg"
done
echo ""
yellow "Next steps:"
echo "  1. Edit ~/.zshrc.local with your machine-specific settings (NVM, SDKMAN, etc.)"
echo "  2. Open a new terminal tab to see the Powerlevel10k prompt"
echo "  3. Open tmux to see the Rococo theme"
echo "  4. In iTerm2: check Profiles > Dynamic Profiles for imported profiles"
echo ""
