# ~/zshrc — shell layout & install

Shawn’s Oh My Zsh **custom** tree and related prompt config live outside upstream
`~/.oh-my-zsh`, so OMZ upgrades never wipe personal patches.

| Path | Role |
|---|---|
| `~/zshrc/custom/` | `ZSH_CUSTOM` — git repo [oh-my-zsh-customizations](https://github.com/sbecker11/oh-my-zsh-customizations) |
| `~/.oh-my-zsh` | Upstream only ([ohmyzsh/ohmyzsh](https://github.com/ohmyzsh/ohmyzsh)) — keep stock |
| `~/.oh-my-zsh/custom` | Optional symlink → `~/zshrc/custom` (compat) |
| `~/.zshrc` | OMZ + oh-my-posh init (`ZSH`, `ZSH_CUSTOM`, `--eval`) |
| `~/.zprofile` | Homebrew `shellenv` (Intel `/usr/local` or Apple Silicon `/opt/homebrew`) |
| `~/.zshenv` | Startup debug helpers (`ZSH_DEBUG_STARTUP=1`) |
| `~/.oh-my-posh-custom.json` | Two-line oh-my-posh theme (branch on line 2) |

Startup “running \<file\>” lines are gated by `ZSH_DEBUG_STARTUP=1` (see `~/.zshenv`).
The `oh-my-zsh.sh` debug line is emitted from `~/.zshrc` **immediately before**
`source "$ZSH/oh-my-zsh.sh"` so upstream `oh-my-zsh.sh` stays unmodified.

---

## Fresh machine install

### 1. Homebrew + core tools

```bash
# Intel Mac
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# Apple Silicon adds /opt/homebrew — ensure ~/.zprofile runs brew shellenv (see step 5)

brew install oh-my-posh
brew install --cask font-meslo-lg-nerd-font
```

### 2. Oh My Zsh (upstream only)

```bash
# Official installer, or:
git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
```

Do **not** put personal scripts under `~/.oh-my-zsh` except via `ZSH_CUSTOM`.

### 3. Clone customizations

```bash
mkdir -p ~/zshrc
git clone git@github.com:sbecker11/oh-my-zsh-customizations.git ~/zshrc/custom

# Optional compat symlink (OMZ default path):
ln -sfn ~/zshrc/custom ~/.oh-my-zsh/custom
```

### 4. Secrets (gitignored)

```bash
# Create if missing, then edit:
cp ~/zshrc/custom/.env-00-script.zsh.example ~/zshrc/custom/.env-00-script.zsh 2>/dev/null || true
$EDITOR ~/zshrc/custom/.env-00-script.zsh
```

`00-script.zsh` sources `~/zshrc/custom/.env-00-script.zsh` on startup. Never commit that file.

### 5. Wire `~/.zshrc` / `~/.zprofile`

Ensure these exist (merge into an existing `~/.zshrc` if you already have one):

```bash
# ~/.zshrc (essentials)
export ZSH="$HOME/.oh-my-zsh"
export ZSH_CUSTOM="$HOME/zshrc/custom"
zstyle ':omz:update' mode disabled

# … plugins, fpath, etc. …

_zsh_startup_debug_interactive "running ~/.oh-my-zsh/oh-my-zsh.sh"  # needs ~/.zshenv helpers
source "$ZSH/oh-my-zsh.sh"

# oh-my-posh 30.x requires --eval so eval "$(…)" receives the init script
if [ "$TERM_PROGRAM" != "Apple_Terminal" ]; then
  eval "$(oh-my-posh init zsh --eval --config ~/.oh-my-posh-custom.json)"
fi
```

```bash
# ~/.zprofile — only the brew that exists on this Mac
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi
```

Copy the prompt theme if you don’t have it yet:

```bash
# From a machine that already works, or restore from backup:
# scp … ~/.oh-my-posh-custom.json
#
# Theme notes:
# - First block: "newline": false  (avoids a blank/> line above the prompt)
# - Second block: "newline": true  (branch + $ on line 2)
# - git branch_icon: "\ue0a0" (needs a Nerd Font)
```

### 6. Terminal font (branch glyph)

iTerm2 → **Settings → Profiles → Text**:

- Font: **MesloLGL Nerd Font** (or PostScript name `MesloLGLNF-Regular`)
- Size: 14 (or preference)

Cursor integrated terminal → `settings.json`:

```json
{
  "terminal.integrated.fontFamily": "MesloLGL Nerd Font",
  "terminal.integrated.fontSize": 14
}
```

Without a Nerd Font, the branch icon shows as � / □.

### 7. Reload

```bash
exec zsh
# or fully quit and reopen iTerm2 (Cmd+Q)
```

### 8. Verify

```bash
# Two-line prompt in a git repo (e.g. ~/bin):
#   time | user@host: path
#   (branch) $

echo "$ZSH_CUSTOM"          # → /Users/…/zshrc/custom
oh-my-posh version
ZSH_DEBUG_STARTUP=1 exec zsh   # optional: print "running …" startup lines
```

---

## What lives in `custom/`

| File | Purpose |
|---|---|
| `00-script.zsh` | Aliases, PATH tweaks, loads `.env-00-script.zsh` |
| `01-omz-overrides.zsh` | Undoes OMZ colored-`diff` wrapper (autocomplete) |
| `themes/`, `plugins/` | Optional custom themes/plugins |
| `.env-00-script.zsh` | Secrets — **gitignored** |

Upstream OMZ patches (auto-update off, diff wrapper) are expressed via `~/.zshrc` /
`01-omz-overrides.zsh`, not by editing `~/.oh-my-zsh/oh-my-zsh.sh`.

---

## Updating

```bash
# Upstream OMZ
omz update   # or: git -C ~/.oh-my-zsh pull

# Personal customizations
git -C ~/zshrc/custom pull

# oh-my-posh
brew upgrade oh-my-posh
```
