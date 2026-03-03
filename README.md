# RococoTermSkin

A harmonized terminal theme suite — zsh + oh-my-zsh + Powerlevel10k + tmux + iTerm2, unified under a custom Rococo color palette.

## Color Palette

| Role | Hex | Preview |
|------|-----|---------|
| Charcoal (bg) | `#1b1b1d` | ![](https://singlecolorimage.com/get/1b1b1d/15x15) |
| Graphite Plum | `#343438` | ![](https://singlecolorimage.com/get/343438/15x15) |
| Ivory (fg) | `#f2e9de` | ![](https://singlecolorimage.com/get/f2e9de/15x15) |
| Rococo Blue | `#7fa8d1` | ![](https://singlecolorimage.com/get/7fa8d1/15x15) |
| Rococo Gold | `#d0b079` | ![](https://singlecolorimage.com/get/d0b079/15x15) |
| Dusty Mauve | `#b184ab` | ![](https://singlecolorimage.com/get/b184ab/15x15) |
| Sage Green | `#7ea57a` | ![](https://singlecolorimage.com/get/7ea57a/15x15) |
| Rose | `#c6828e` | ![](https://singlecolorimage.com/get/c6828e/15x15) |
| Lavender Gray | `#bcaec2` | ![](https://singlecolorimage.com/get/bcaec2/15x15) |

## What's Included

```
RococoTermSkin/
├── install.sh                  # One-click setup script
├── zsh/
│   ├── .zshrc                  # Portable core (OMZ + P10k)
│   └── .zshrc.local.example    # Template for machine-specific config
├── p10k/
│   └── .p10k.zsh              # Powerlevel10k config (classic, 2-line, transient prompt)
├── tmux/
│   └── .tmux.conf.local       # oh-my-tmux overrides + Rococo status bar
└── iterm2/
    └── profiles.json          # Dynamic Profiles (Default + SideScreen)
```

### Zsh

Split into portable core and machine-local config:
- **`.zshrc`** — P10k instant prompt, oh-my-zsh bootstrap, plugin list
- **`.zshrc.local`** — NVM, SDKMAN, Conda, API keys, machine-specific paths (git-ignored)

### Powerlevel10k

Classic powerline style with: nerdfont-v3 icons, angled separators, sharp heads/tails, 2-line dotted prompt, transient prompt, 24h clock.

### Tmux

Built on [oh-my-tmux](https://github.com/gpakosz/.tmux) with full Rococo color overrides. Includes:
- Custom split bindings (`/` `|` `\` for vertical, `-` `=` for horizontal)
- Mouse mode enabled
- Gradient battery bar in Rococo palette
- TPM with catppuccin/tmux plugin

### iTerm2

Two profiles exported as Dynamic Profiles:
- **Default** — MonacoNFM 15pt, 25% transparency, blur
- **SideScreen** — secondary display variant

## Quick Start

```bash
git clone <this-repo> ~/Dev/RococoTermSkin
cd ~/Dev/RococoTermSkin
./install.sh
```

The installer will:

1. Check prerequisites (`git`, `zsh`)
2. Back up existing configs with timestamped `.bak` suffix
3. Clone oh-my-zsh, Powerlevel10k, oh-my-tmux, and TPM (if not present)
4. Symlink all config files to `$HOME`
5. Deploy iTerm2 dynamic profiles
6. Create `~/.zshrc.local` from the example template

Everything is idempotent — safe to re-run.

## Post-Install

1. **Edit `~/.zshrc.local`** — uncomment and fill in your NVM, SDKMAN, Conda, API keys
2. **Open a new terminal tab** to see the P10k prompt
3. **Launch tmux** to see the Rococo status bar
4. **iTerm2**: the profiles appear automatically under *Profiles > Dynamic Profiles*
5. **Tmux plugins**: press `prefix + I` inside tmux to install plugins via TPM

## Requirements

- macOS (iTerm2 profiles are macOS-only; everything else is cross-platform)
- zsh, git
- A [Nerd Font](https://www.nerdfonts.com/) (MonacoNFM recommended)
