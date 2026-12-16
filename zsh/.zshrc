# History
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=10000
setopt extended_history hist_expire_dups_first hist_ignore_dups hist_ignore_space hist_verify share_history
setopt auto_cd auto_pushd pushd_ignore_dups interactive_comments

# Completion
fpath=(~/.zsh/completions $fpath)
mkdir -p ~/.cache/zsh
autoload -Uz compinit && compinit -d ~/.cache/zsh/zcompdump
autoload -U +X bashcompinit && bashcompinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# kubectl completion, regenerated when kubectl is updated
[[ ~/.cache/kubectl.zsh -nt =kubectl ]] || kubectl completion zsh > ~/.cache/kubectl.zsh
source ~/.cache/kubectl.zsh
complete -o nospace -C terraform terraform
for f in ~/.local/completion/*; do source $f; done

# Keys: up/down search history by what's typed, ctrl+arrows jump words
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey -e
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char

# Aliases
alias ls='ls --color=auto'
alias l='ls -lah'
alias ll='ls -lh'
alias grep='grep --color=auto'
alias -- -='cd -'
alias history='history 1'
alias vi=vim
alias code=code-insiders
alias cdp="cd ~/projects"
alias cdg="cd ~/go/src/github.com/NissesSenap"
alias g=git
alias gst='git status'
alias gp='git push'
alias gpr='git pull --rebase'
alias k=kubectl
alias kgp='kubectl get pods'
alias kgd='kubectl get deployment'
alias kl='kubectl logs'
alias tf=terraform

cheat () {
  curl cht.sh/$1
}

export EDITOR=vim
export PROMPT_EOL_MARK=''
export MANPAGER="less -R --use-color -Dd+r -Du+b"

# Go: installed manually in /usr/local/go (Fedora lags behind)
export GOPATH=$HOME/go
export PATH="/usr/local/go/bin:$PATH:$HOME/bin:$GOPATH/bin"

export PATH="$HOME/.local/bin:$PATH"
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

export DOCKER_BUILDKIT=1
export JAVA_HOME=/usr/lib/jvm/java-25-openjdk

# gcloud client-cert auth via TPM
export SOFTHSM2_CONF="$HOME/.config/softhsm2/softhsm2.conf"
export GOOGLE_API_USE_CLIENT_CERTIFICATE=1
export TSS2_LOG=fapi+NONE
export TPM2_PKCS11_BACKEND=esysdb

# uv
export UV_ENABLED=true
export UV_KEYRING_PROVIDER=subprocess
export UV_INDEX_URL=https://oauth2accesstoken@pypi.kognic.io/simple

eval "$(direnv hook zsh)"
eval "$(starship init zsh)"

# must be last
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh 2>/dev/null
