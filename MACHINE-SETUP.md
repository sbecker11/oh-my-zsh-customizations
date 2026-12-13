# Fresh Mac setup (Shawn’s shell)

Do these steps **in order**. When finished you should have:

- Oh My Zsh (stock) at `~/.oh-my-zsh`
- Personal scripts at `~/zshrc/custom` (`$ZSH_CUSTOM`)
- Home files restored from `~/bin/dotfiles/`
- oh-my-posh + Meslo Nerd Font + `glow` (markdown viewer)

**Read this file:** `glow ~/zshrc/custom/MACHINE-SETUP.md`  
(or from a checkout: `glow MACHINE-SETUP.md`)

---

## Quick map (where things live)

| What | Path | Notes |
|------|------|--------|
| Upstream Oh My Zsh | `~/.oh-my-zsh` | Stock only — never put personal scripts here |
| Stock OMZ “custom” folder | `~/.oh-my-zsh/custom` | Examples only; see `WHERE-ARE-CUSTOMIZATIONS.md` |
| **Your** OMZ customizations | `~/zshrc/custom` | Repo: `oh-my-zsh-customizations` |
| Utility scripts | `~/bin` | Repo: `home-bin` (private) |
| Dotfile snapshots | `~/bin/dotfiles/` | Copied into `~` on install |
| Live shell config | `~/.zshrc`, `~/.zprofile`, `~/.zshenv` | Restored from snapshots |
| Prompt theme | `~/.oh-my-posh-custom.json` | Two-line prompt (branch on line 2) |

---

## Checklist

### 0. Prerequisites

- [ ] GitHub SSH works: `ssh -T git@github.com`
- [ ] You know whether this Mac is **Apple Silicon** (`/opt/homebrew`) or **Intel** (`/usr/local`)

### 1. Homebrew + tools

```bash
# Install Homebrew if missing:
#   https://brew.sh
# Apple Silicon: ensure ~/.zprofile will run `brew shellenv` (step 3 restores that)

brew install oh-my-posh glow
brew install --cask font-meslo-lg-nerd-font
```

### 2. Oh My Zsh (upstream only)

```bash
# Skip if ~/.oh-my-zsh already exists
git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
```

Do **not** put personal scripts under `~/.oh-my-zsh` (use `~/zshrc/custom` instead).

Optional pointer so future-you isn’t confused:

```bash
cat > ~/.oh-my-zsh/custom/WHERE-ARE-CUSTOMIZATIONS.md <<'EOF'
Personal customizations live in ~/zshrc/custom ($ZSH_CUSTOM).
See ~/zshrc/custom/MACHINE-SETUP.md
EOF
```

### 3. Clone `home-bin` and restore home files

`home-bin` is **private** — use SSH.

```bash
# Skip clone if ~/bin already exists
git clone git@github.com:sbecker11/home-bin.git ~/bin
# or: git -C ~/bin pull

DOTFILES=~/bin/dotfiles
cp "$DOTFILES/zshrc" ~/.zshrc
cp "$DOTFILES/zprofile" ~/.zprofile
cp "$DOTFILES/zshenv" ~/.zshenv
cp "$DOTFILES/oh-my-posh-custom.json" ~/.oh-my-posh-custom.json

mkdir -p ~/zshrc
cp "$DOTFILES/zshrc-layout-README.md" ~/zshrc/README.md

mkdir -p "$HOME/Library/Application Support/Cursor/User"
cp "$DOTFILES/cursor-settings.json" \
  "$HOME/Library/Application Support/Cursor/User/settings.json"
```

Restored `~/.zshrc` already sets:

```bash
export ZSH_CUSTOM="$HOME/zshrc/custom"
```

### 4. Clone OMZ customizations into `$ZSH_CUSTOM`

**Correct path:** `~/zshrc/custom` (not `~/zshrc/oh-my-zsh-customizations`).

```bash
mkdir -p ~/zshrc

# If you already cloned to the wrong folder name, fix it:
#   mv ~/zshrc/oh-my-zsh-customizations ~/zshrc/custom

# Fresh clone:
git clone git@github.com:sbecker11/oh-my-zsh-customizations.git ~/zshrc/custom
```

### 5. Secrets (not in git)

```bash
$EDITOR ~/zshrc/custom/.env-00-script.zsh
```

Example:

```bash
export OPENAI_API_KEY="…"
export ANTHROPIC_API_KEY="…"
```

`00-script.zsh` sources this file on startup. **Never commit it.**

### 6. Terminal font (branch glyph)

**iTerm2** → Settings → Profiles → Text:

- Font: **MesloLGL Nerd Font** (or `MesloLGLNF-Regular`)
- Size: 14 (or preference)

**Cursor** (already set if you restored `cursor-settings.json`):

```json
{
  "terminal.integrated.fontFamily": "MesloLGL Nerd Font",
  "terminal.integrated.fontSize": 14
}
```

Without a Nerd Font, the branch icon shows as � / □.

### 7. Reload and verify

```bash
exec zsh

echo "$ZSH_CUSTOM"          # must be: …/zshrc/custom
ls "$ZSH_CUSTOM/00-script.zsh"
oh-my-posh version
glow --version

# In a git repo (e.g. ~/bin), expect a two-line prompt:
#   time | user@host: path
#   (branch) $

# Optional: noisy startup traces
ZSH_DEBUG_STARTUP=1 exec zsh
```

---

## Markdown docs (view with glow)

From any machine with `glow` installed:

```bash
# List docs under ~/bin and ~/zshrc
find ~/bin ~/zshrc -name '*.md' -not -path '*/.git/*' | sort

# Read the install guide
glow ~/zshrc/custom/MACHINE-SETUP.md

# Other useful docs
glow ~/bin/README.md
glow ~/bin/dotfiles/README.md
glow ~/zshrc/README.md
glow ~/zshrc/custom/README.md
```

| File | Purpose |
|------|---------|
| `~/zshrc/custom/MACHINE-SETUP.md` | **This file** — full install checklist |
| `~/zshrc/README.md` | Layout explanation (why paths exist) |
| `~/bin/dotfiles/README.md` | How to restore / refresh home-file snapshots |
| `~/bin/README.md` | What `home-bin` contains |
| `~/zshrc/custom/README.md` | What’s inside the customizations repo |

---

## What’s in `~/zshrc/custom`

| File | Purpose |
|------|---------|
| `00-script.zsh` | Aliases, PATH tweaks, loads `.env-00-script.zsh` |
| `01-omz-overrides.zsh` | Undoes OMZ colored-`diff` wrapper (fixes autocomplete) |
| `themes/`, `plugins/` | Optional custom themes/plugins |
| `.env-00-script.zsh` | Secrets — **gitignored** |

Upstream OMZ behavior (auto-update off, diff wrapper) is controlled via `~/.zshrc` /
`01-omz-overrides.zsh`, **not** by editing `~/.oh-my-zsh/oh-my-zsh.sh`.

Prompt theme notes (`~/.oh-my-posh-custom.json`):

- First block: `"newline": false` (avoids a blank/`>` line above the prompt)
- Second block: `"newline": true` (branch + `$` on line 2)
- git `branch_icon`: `"\ue0a0"` (needs a Nerd Font)

---

## Keeping things updated

```bash
omz update                                    # or: git -C ~/.oh-my-zsh pull
git -C ~/zshrc/custom pull
brew upgrade oh-my-posh glow

# After editing live home files on a working machine, refresh snapshots:
cp ~/.zshrc ~/bin/dotfiles/zshrc
cp ~/.zprofile ~/bin/dotfiles/zprofile
cp ~/.zshenv ~/bin/dotfiles/zshenv
cp ~/.oh-my-posh-custom.json ~/bin/dotfiles/oh-my-posh-custom.json
cp ~/zshrc/README.md ~/bin/dotfiles/zshrc-layout-README.md
cp "$HOME/Library/Application Support/Cursor/User/settings.json" \
  ~/bin/dotfiles/cursor-settings.json

git -C ~/bin add dotfiles && git -C ~/bin commit -m "Refresh shell dotfile snapshots" && git -C ~/bin push
```
