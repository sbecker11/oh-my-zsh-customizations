# Oh My Zsh Custom Configuration

Custom zsh scripts, themes, and plugins for Oh My Zsh.

## Setup

### API Keys and Secrets

API keys and secrets are stored in `.env-00-script.zsh`, which is **not tracked by git** (listed in `.gitignore`).

1. Copy the template and add your actual API keys:
   ```bash
   # The .env-00-script.zsh file should already exist with placeholders
   # Edit it and replace the placeholders with your actual keys
   vim ~/.oh-my-zsh/custom/.env-00-script.zsh
   ```

2. Add your API keys:
   ```bash
   # Example:
   export OPENAI_API_KEY="sk-your-actual-key-here"
   export ANTHROPIC_API_KEY="sk-ant-your-actual-key-here"
   ```

3. The `00-script.zsh` will automatically source this file on shell startup.

## Files

- **00-script.zsh** - Main custom script with aliases and path configuration
- **.env-00-script.zsh** - API keys and secrets (gitignored, not committed)
- **.gitignore** - Excludes sensitive files from version control
- **themes/** - Custom zsh themes
- **plugins/** - Custom zsh plugins

## Important

⚠️ **Never commit API keys or secrets to git!**

The `.env-00-script.zsh` file is in `.gitignore` to prevent accidental commits.
