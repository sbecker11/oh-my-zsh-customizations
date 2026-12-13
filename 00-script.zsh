_zsh_startup_debug_interactive "running ~/zshrc/custom/00-script.zsh"

# Load API keys (gitignored). Path follows ZSH_CUSTOM → ~/zshrc/custom.
source ~/zshrc/custom/.env-00-script.zsh 2>/dev/null || true

# You can put files here to add functionality separated per file, which
# will be ignored by git.
# Files on the custom/ directory will be automatically loaded by the init
# script, in alphabetical order.

# For example: add yourself some shortcuts to projects you often work on.
#
# brainstormr=~/Projects/development/planetargon/brainstormr
# cd $brainstormr
#

#---------------------#
# my standard aliases
#---------------------#
alias cd..="cd .."
alias cd...="cd ../.."
alias cd....="cd ../../.."
alias cd.....="cd ../../../.."
alias ll="ls -alhFp"
alias iso8601='date -u "+%FT%T UTC"'
alias micros='date -j -f "%a %b %d %T %Z %Y" "`date`" "+%s000000"'
# Print PATH one dir per line. Uniqueness is enforced at startup in ~/.zshrc
# (`typeset -gU path PATH`); this only displays.
paths() { print -r -- "$PATH" | tr ':' '\n' }
alias path=paths
pythonpaths() { [[ -n $PYTHONPATH ]] && print -l -- ${(s.:.)PYTHONPATH} }
alias iterm2-kafka='echo -e "\033]50;SetProfile=kafka-streaming-pipeline\a"'
alias iterm2-default='echo -e "\033]50;SetProfile=Default\a"'
alias vault-serve='vault server -dev'

# the venv aliases
venv-activate() {
    source ~/bin/venv-activate-project
}
alias venv-deactivate='deactivate'
venv-make() {
    ~/bin/venv-create && source ~/bin/venv-activate-project
}
venv-destroy() {
    ~/bin/venv-destroy && deactivate
}

#---------------------#
if [ -d /Applications/PyCharm.app ]; then
  export PYCHARM_HOME=/Applications/PyCharm.app/Contents/MacOS
  export PATH=${PYCHARM_HOME}:${PATH}
fi

#---------------------#
# vscode
export VSCODE_SETTINGS="$HOME/Library/Application Support/Code/User"

#---------------------#
# my standard path
#---------------------#
path=(~/bin . $path)
_zsh_startup_debug_interactive "PATH+=~/bin"

#----------#
# python 3.8 (Intel Homebrew only — skip if not installed)
#-----------#
if [[ -d /usr/local/opt/python@3.8/bin ]]; then
  path=(/usr/local/opt/python@3.8/bin $path)
  _zsh_startup_debug_interactive "PATH+=python3.8"
fi

#----------#
# helm
#----------#

if [[ -d /usr/local/opt/helm ]]; then
  export HELM_HOME=/usr/local/opt/helm
  path=($HELM_HOME $path)
  _zsh_startup_debug_interactive "PATH+=helm"
fi

#----------#
# google-cloud-sdk (disabled)
#----------#
# if [ -d /usr/local/opt/google-cloud-sdk ]; then
#   export CLOUDSDK_HOME=/usr/local/opt/google-cloud-sdk
#   export PATH=$CLOUDSDK_HOME:$PATH
#   _zsh_startup_debug_interactive "PATH:+=google-cloud-sdk"
# fi

#-------------
# maven 3.6.2  
#-------------#
# export M2_HOME=$HOME/.m2
# export LDFLAGS="${LDFLAGS} -L/usr/local/opt/openssl/lib"

#-----------------------------------#
# awscli and command line completion
#-----------------------------------#
_zsh_startup_debug_interactive "adding AWS CLI command line completion"
if [ -f /usr/local/bin/aws_completer ]; then
  complete -C /usr/local/bin/aws_completer
fi

#----------#
# postgres
#----------#
# export PG_HOME=/usr/local/opt/postgresql@9.4
# export PATH=${PATH}:${PG_HOME}/bin
# echo "PATH+=postgresql@9.4"
# export PGDATA=/usr/local/var/postgres
# alias show-pg-status='pg_ctl status'
# alias open-pg-docs='open https://www.postgresql.org/docs/13/app-initdb.html'
# alias list-services="brew services list"
# alias restart-postgresql="brew services restart postgresql"

#-----#
# X11 #
#-----#
export DISPLAY=:0.0
path=($path /usr/X11R6/bin)


#-----#
# AWS
#-----#

# export BASH_SILENCE_DEPRECATION_WARNING=1

# export PATH="/usr/local/sbin:$PATH"

# CLIPFILE
#export CF_WRK_BASE=~/workspace-clipfile
#export CF_SYS_ENV=scb-dev
#export CATALINA_HOME=/usr/local/opt/tomcat@8/libexec

# source <(kubectl completion bash)
# alias k=kubectl
# complete -F __start_kubectl k

alias code="/Applications/Visual\ Studio\ Code.app/Contents/MacOS/Electron"

# test -e "${HOME}/.iterm2_shell_integration.bash" && source "${HOME}/.iterm2_shell_integration.bash"

alias aws-sso-login='aws sso login'

if [[ -n "$ZSH_DEBUG_STARTUP" && -o interactive ]]; then
  if command -v python3 >/dev/null 2>&1; then
    python3 --version >&2
  elif command -v python >/dev/null 2>&1; then
    python --version >&2
  else
    print -u2 "python: not found"
  fi
  if command -v pip3 >/dev/null 2>&1; then
    print -u2 "pip $(pip3 --version 2>/dev/null | awk '{print $2}')"
  elif command -v pip >/dev/null 2>&1; then
    print -u2 "pip $(pip --version 2>/dev/null | awk '{print $2}')"
  fi
fi
alias pip-upgrade='python3 -m pip install --upgrade pip'
alias ubuntu-bash="docker run -it ubuntu:16.04 /bin/bash"

alias git-log="git log --graph --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%an%C(reset)%C(bold yellow)%d%C(reset) %C(dim white)- %s%C(reset)' --all"

# Optional: iTerm2 shell integration (install from iTerm2 → Install Shell Integration)
if [[ -f ~/.iterm2_shell_integration.zsh ]]; then
  . ~/.iterm2_shell_integration.zsh
  _zsh_startup_debug_interactive "iterm2 running on $(uname -m)"
fi

#----------------------------------------
alias pgrep-olama='pgrep -f ollama | xargs ps -f -p'
alias pkill-olama='pkill ollama'
alias docker-openwebui='docker run -d -p 3000:8080 -v ollama:/root/.ollama -v open-webui:/app/backend/data --name open-webui --restart always ghcr.io/open-webui/open-webui:ollama'
alias docker-ls-openwebui='docker containers ls'

# The next line updates PATH for the Google Cloud SDK (disabled).
# _zsh_startup_debug_interactive "adding Google Cloud SDK to PATH (00-script)"
# if [ -f '/Users/sbecker11/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/sbecker11/google-cloud-sdk/path.zsh.inc'; fi

# _zsh_startup_debug_interactive "adding Google Cloud command line completion"
# if [ -f '/Users/sbecker11/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/sbecker11/google-cloud-sdk/completion.zsh.inc'; fi

# add sbin to PATH
path=($path /usr/local/sbin)
