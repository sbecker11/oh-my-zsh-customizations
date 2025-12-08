echo "running ~/.oh-my-zsh/custom/00-script.zsh"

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
alias ll="ls -alFp"
alias iso8601='date -u "+%FT%T UTC"'
alias micros='date -j -f "%a %b %d %T %Z %Y" "`date`" "+%s000000"'
alias path='tr ":" "\n" <<< "$PATH"' 
alias paths='echo $PATH | tr ":" "\n"'
alias pythonpaths='echo $PYTHONPATH | tr ":" "\n"'
alias iterm2-kafka='echo -e "\033]50;SetProfile=kafka-streaming-pipeline\a"'
alias iterm2-default='echo -e "\033]50;SetProfile=Default\a"'
alias vault-serve='vault server -dev'
alias cdyt='pushd ~/workspace-youtube/youtube-search-app'
alias cdfl='pushd ~/workspace-flock/resume-flock''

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

#---------------------------
# Load API keys from .env-00-script.zsh (not tracked by git)
if [ -f ~/.oh-my-zsh/custom/.env-00-script.zsh ]; then
  source ~/.oh-my-zsh/custom/.env-00-script.zsh
fi

#---------------------------
# HashiCorp Vault
if [ -f ./.env-vault ]; then
  . ./.env-vault
fi

#---------------------------
# OPENAI
if [ -f ./.env-openai ]; then
  . ./.env-openai
fi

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
export PATH=${PATH}:~/bin:./
echo "PATH+=~/bin"

#---------------------#
# multi-line prompt
# with iterm2 squelch mark inseted for Cmd-Shift-Up and Down arrow keys
#---------------------#
# PS1='
# \[$(iterm2_prompt_mark)\]$PWD
# >'

#-------------------------#
# iterm2 shell integration
#-------------------------#
# source ~/.iterm2_shell_integration.bash

#----------#
# python 3.8	
#-----------#
PYTHON3_HOME=/usr/local/opt/python@3.8
PATH=$PYTHON3_HOME/bin:$PATH
echo "PATH+=python3.8"

#----------#
# helm
#----------#

if [ -d /usr/local/opt/helm ]; then
  export HELM_HOME=/usr/local/opt/helm
  export PATH=$HELM_HOME:$PATH
  echo "PATH+=helm"
fi

#----------#
# google-cloud-sdk
#----------#
if [ -d /usr/local/opt/google-cloud-sdk ]; then
  export CLOUDSDK_HOME=/usr/local/opt/google-cloud-sdk
  export PATH=$CLOUDSDK_HOME:$PATH
  echo "PATH:+=google-cloud-sdk"
fi

#------#
# java
# see https://stackoverflow.com/a/44169445
# go to /Library/Java/JavaVirtualMachines and rename Info.plist under all
# <jdk-version>/Contents directories to Info.plist.disabled except for one. 
# `/usr/libexec/java_home` will return the highest <jdk-version> that
# has a <jdk-version>/Contents/Info.plist file.
#------#
export JAVA_HOME=/usr/local/Cellar/openjdk@8/1.8.0+345
# export JAVA_HOME=/Library/Java/JavaVirtualMachines/jdk1.8.0_271.jdk/Contents/Home
export PATH=${PATH}:${JAVA_HOME}/bin
echo "PATH+=jdk1.8.0" 

#-------------
# maven 3.6.2  
#-------------#
export M2_HOME=$HOME/.m2
export LDFLAGS="${LDFLAGS} -L/usr/local/opt/openssl/lib"

#-----------------------------------#
# awscli and command line completion
#-----------------------------------#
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
export PATH=${PATH}:/usr/X11R6/bin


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

alias cd-tt='cd ~/workspace-angel/tuttle-twins-image-classification && activate'
alias aws-sso-login='aws sso login'

python --version
pip --version
alias pip-upgrade='python3 -m pip install --upgrade pip'
alias ubuntu-bash="docker run -it ubuntu:16.04 /bin/bash"

alias git-log="git log --graph --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%an%C(reset)%C(bold yellow)%d%C(reset) %C(dim white)- %s%C(reset)' --all"

. ~/.iterm2_shell_integration.zsh

echo "iterm2 running on $(uname -m)"

#----------------------------------------
alias pgrep-olama='pgrep -f ollama | xargs ps -f -p'
alias pkill-olama='pkill ollama'
alias docker-openwebui='docker run -d -p 3000:8080 -v ollama:/root/.ollama -v open-webui:/app/backend/data --name open-webui --restart always ghcr.io/open-webui/open-webui:ollama'
alias docker-ls-openwebui='docker containers ls'


# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/sbecker11/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/sbecker11/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/sbecker11/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/sbecker11/google-cloud-sdk/completion.zsh.inc'; fi

# add sbin to PATH
export PATH=${PATH}:/usr/local/sbin
