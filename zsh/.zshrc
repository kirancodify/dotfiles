export TERM="xterm-256color"

# workaround as per https://superuser.com/questions/1222867/zsh-completion-functions-broken
FPATH=$HOME/.oh-my-zsh/plugins/git:$HOME/.oh-my-zsh/functions:$HOME/.oh-my-zsh/completions:/usr/share/zsh/site-functions:/usr/share/zsh/$ZSH_VERSION/functions

export FPATH
export DEFAULT_USER=$USER
export LANG=en_US.UTF-8

export NODE_PATH=$NODE_PATH:$HOME/.npm-global/lib/node_modules
export JAVA_HOME=/usr/java/latest
export PATH=$JAVA_HOME/bin:~/.npm-global/bin:$HOME/bin:/usr/local/bin:$PATH

export ZSH=$HOME/.oh-my-zsh

bindkey -e
bindkey '^[[1;9C' forward-word
bindkey '^[[1;9D' backward-word

DISABLE_MAGIC_FUNCTIONS=true
ZSH_AUTOSUGGEST_MANUAL_REBIND=1
ZSH_THEME="agnoster"
COMPLETION_WAITING_DOTS="true"
DISABLE_UNTRACKED_FILES_DIRTY="true"

plugins=(zsh-autosuggestions git docker docker-compose autojump zsh-syntax-highlighting dnf npm kube-ps1)

source $ZSH/oh-my-zsh.sh
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
PROMPT='$(kube_ps1)'$PROMPT

# NVM
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

# Git aliases
alias grm="git rebase master"
alias grc="git rebase --continue"
alias gra="git rebase --abort"
alias grs="git rebase --skip"
alias gpo="git push origin"
alias gpl="ggpull"
alias gps="ggpush"
alias gplo="git pull origin"
alias gs="git stash"
alias gsa="git stash apply"

# Docker aliases
alias dps="docker ps"
alias dk="docker kill"
alias dpsa="docker ps -a"
alias drm="docker rm"

# Kubernetes aliases
alias kx='SHELL= kubectx'
alias kn='SHELL= kubens'

# General aliases
alias vi="vim"
alias cl="clear"
alias zshconf="vim ~/.zshrc"
alias ohmyzsh="vim ~/.oh-my-zsh"

[ -f ~/.kubectl_aliases ] && source ~/.kubectl_aliases

# Pyenv
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"

# Secrets (API keys, tokens - not checked into git)
[ -f ~/.secrets ] && source ~/.secrets

export TOOL_SCHEMA_NO_PARAM_OBJECT_IF_NO_PARAMS=true
export MODEL="gemini/gemini-2.5-flash"

export PATH="$PATH:/Users/kkumar/.local/bin"
export PATH="/Users/kkumar/.antigravity/antigravity/bin:$PATH"
