# Oh My Zsh customizations

Personal Oh My Zsh scripts, themes, and plugins for Shawn Becker.

**Clone this repo to exactly:**

```text
~/zshrc/custom
```

That path is `$ZSH_CUSTOM` in Shawn’s `~/.zshrc`.  
Do **not** clone to `~/zshrc/oh-my-zsh-customizations` (common mistake).

## Install a whole machine

```bash
glow MACHINE-SETUP.md
# or after clone:
glow ~/zshrc/custom/MACHINE-SETUP.md
```

## Quick clone

```bash
mkdir -p ~/zshrc
git clone git@github.com:sbecker11/oh-my-zsh-customizations.git ~/zshrc/custom
```

Then either restore `~/.zshrc` from private
[`home-bin` `dotfiles/`](https://github.com/sbecker11/home-bin/tree/main/dotfiles)
(recommended), or set before OMZ loads:

```bash
export ZSH_CUSTOM="$HOME/zshrc/custom"
```

Leave `~/.oh-my-zsh/custom` as **stock Oh My Zsh**. A
`WHERE-ARE-CUSTOMIZATIONS.md` pointer there documents the real path.

## API keys and secrets

Secrets live in `.env-00-script.zsh` (**gitignored**).

```bash
$EDITOR ~/zshrc/custom/.env-00-script.zsh
```

Example:

```bash
export OPENAI_API_KEY="…"
export ANTHROPIC_API_KEY="…"
```

`00-script.zsh` sources that file on startup. **Never commit secrets.**

## Files

| Path | Role |
|------|------|
| `MACHINE-SETUP.md` | Full Mac install checklist |
| `00-script.zsh` | Aliases, PATH, loads `.env-00-script.zsh` |
| `01-omz-overrides.zsh` | Removes OMZ’s colored `diff` wrapper (fixes autocomplete) |
| `.env-00-script.zsh` | Secrets (gitignored) |
| `themes/` | Custom themes |
| `plugins/` | Custom plugins |

## Startup debug

```bash
ZSH_DEBUG_STARTUP=1 exec zsh
```

Helpers live in `~/.zshenv`. Default is quiet.
