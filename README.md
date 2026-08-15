# Oh My Zsh customizations

Personal Oh My Zsh scripts, themes, and plugins for Shawn Becker.

**Full machine install** (Oh My Zsh + `ZSH_CUSTOM` path + oh-my-posh + Nerd Font):
see **[MACHINE-SETUP.md](./MACHINE-SETUP.md)** (also kept as `~/zshrc/README.md` on a configured machine).

This repo is meant to be cloned to **`~/zshrc/custom`** and selected with:

```bash
export ZSH_CUSTOM="$HOME/zshrc/custom"
```

Do not keep a second copy under `~/.oh-my-zsh/custom` unless it is a symlink to
`~/zshrc/custom`.

## Quick clone

```bash
mkdir -p ~/zshrc
git clone git@github.com:sbecker11/oh-my-zsh-customizations.git ~/zshrc/custom
ln -sfn ~/zshrc/custom ~/.oh-my-zsh/custom   # optional compat symlink
```

Then point `ZSH_CUSTOM` at `~/zshrc/custom` in `~/.zshrc` (before
`source "$ZSH/oh-my-zsh.sh"`).

## API keys and secrets

Secrets live in `.env-00-script.zsh`, which is **not** tracked (see `.gitignore`).

1. Create/edit the env file:

   ```bash
   $EDITOR ~/zshrc/custom/.env-00-script.zsh
   ```

2. Example contents:

   ```bash
   export OPENAI_API_KEY="…"
   export ANTHROPIC_API_KEY="…"
   ```

3. `00-script.zsh` sources that file on startup (`source ~/zshrc/custom/.env-00-script.zsh`).

⚠️ **Never commit API keys or secrets.**

## Files

| Path | Role |
|---|---|
| `00-script.zsh` | Aliases, PATH, loads `.env-00-script.zsh` |
| `01-omz-overrides.zsh` | Removes OMZ’s colored `diff` wrapper (fixes autocomplete) |
| `.env-00-script.zsh` | Secrets (gitignored) |
| `themes/` | Custom themes |
| `plugins/` | Custom plugins |

## Startup debug

With `ZSH_DEBUG_STARTUP=1` in the environment (helpers in `~/.zshenv`), scripts
print `running <path>` lines. Default is quiet.
