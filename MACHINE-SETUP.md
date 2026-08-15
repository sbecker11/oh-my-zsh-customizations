# ~/zshrc — shell layout & install

Shawn’s Oh My Zsh **custom** tree and related prompt config live outside upstream
`~/.oh-my-zsh`, so OMZ upgrades never wipe personal patches.

| Path | Role |
|---|---|
| `~/zshrc/custom/` | `ZSH_CUSTOM` — git repo [oh-my-zsh-customizations](https://github.com/sbecker11/oh-my-zsh-customizations) |
| `~/.oh-my-zsh` | Upstream only ([ohmyzsh/ohmyzsh](https://github.com/ohmyzsh/ohmyzsh)) — keep stock |
| `~/.oh-my-zsh/custom` | **Stock OMZ examples only** — see `WHERE-ARE-CUSTOMIZATIONS.md` there; do not put personal scripts here |
| `~/bin/dotfiles/` | Private snapshots of live home files ([home-bin](https://github.com/sbecker11/home-bin)) |
| `~/.zshrc` | OMZ + oh-my-posh init (`ZSH`, `ZSH_CUSTOM`, `--eval`) |
| `~/.zprofile` | Homebrew `shellenv` (Intel `/usr/local` or Apple Silicon `/opt/homebrew`) |
| `~/.zshenv` | Startup debug helpers (`ZSH_DEBUG_STARTUP=1`) |
| `~/.oh-my-posh-custom.json` | Two-line oh-my-posh theme (branch on line 2) |

**Live home-file snapshots** (private): [`sbecker11/home-bin`](https://github.com/sbecker11/home-bin) → `~/bin/dotfiles/`  
(`zshrc`, `zprofile`, `zshenv`, `oh-my-posh-custom.json`, this README).

Startup “running \<file\>” lines are gated by `ZSH_DEBUG_STARTUP=1` (see `~/.zshenv`).
The `oh-my-zsh.sh` debug line is emitted from `~/.zshrc` **immediately before**
`source "$ZSH/oh-my-zsh.sh"` so upstream `oh-my-zsh.sh` stays unmodified.

---

## Fresh machine install

### 1. Homebrew + core tools

```bash
# Intel Mac
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# Apple Silicon adds /opt/homebrew — brew shellenv is in the restored ~/.zprofile

brew install oh-my-posh
brew install --cask font-meslo-lg-nerd-font
```

### 2. Oh My Zsh (upstream only)

```bash
git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
```

Do **not** put personal scripts under `~/.oh-my-zsh` except via `ZSH_CUSTOM`.

### 3. Clone home-bin and restore live home files

`home-bin` is **private** — authenticate with GitHub SSH/HTTPS first.

```bash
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

Details: [`~/bin/dotfiles/README.md`](https://github.com/sbecker11/home-bin/blob/main/dotfiles/README.md).  
Former `macos-bash-scripts` VPC helpers now live in `~/bin/aws/` (that GitHub repo is archived).

### 4. Clone OMZ customizations

```bash
git clone git@github.com:sbecker11/oh-my-zsh-customizations.git ~/zshrc/custom
# Leave ~/.oh-my-zsh/custom as stock OMZ. Personal scripts use ZSH_CUSTOM only.
# Optional: add a pointer file like WHERE-ARE-CUSTOMIZATIONS.md under stock custom/.
```

Restored `~/.zshrc` already sets `ZSH_CUSTOM="$HOME/zshrc/custom"`.

### 5. Secrets (gitignored — not in home-bin)

```bash
$EDITOR ~/zshrc/custom/.env-00-script.zsh
```

`00-script.zsh` sources that file on startup. Never commit it.

### 6. Terminal font (branch glyph)

iTerm2 → **Settings → Profiles → Text**:

- Font: **MesloLGL Nerd Font** (or `MesloLGLNF-Regular`)
- Size: 14 (or preference)

Cursor → `settings.json`:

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
echo "$ZSH_CUSTOM"          # → …/zshrc/custom
oh-my-posh version
# In a git repo (e.g. ~/bin), expect a two-line prompt:
#   time | user@host: path
#   (branch) $
ZSH_DEBUG_STARTUP=1 exec zsh   # optional startup "running …" lines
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

Prompt theme notes (in `~/.oh-my-posh-custom.json` / home-bin snapshot):

- First block: `"newline": false` (avoids a blank/`>` line above the prompt)
- Second block: `"newline": true` (branch + `$` on line 2)
- git `branch_icon`: `"\ue0a0"` (needs a Nerd Font)

---

## Updating

```bash
omz update                                    # or: git -C ~/.oh-my-zsh pull
git -C ~/zshrc/custom pull
brew upgrade oh-my-posh

# After editing live home files on a working machine, refresh snapshots:
cp ~/.zshrc ~/.zprofile ~/.zshenv ~/.oh-my-posh-custom.json ~/bin/dotfiles/
cp ~/zshrc/README.md ~/bin/dotfiles/zshrc-layout-README.md
# rename copies to snapshot names if needed — see ~/bin/dotfiles/README.md
git -C ~/bin add dotfiles && git -C ~/bin commit -m "Refresh shell dotfile snapshots" && git -C ~/bin push
```
