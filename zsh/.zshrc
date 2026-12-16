export ZSH="$HOME/.oh-my-zsh"

# Try starship in a subshell: `PROMPT_STARSHIP=1 zsh`
if [[ -n $PROMPT_STARSHIP ]]; then
  ZSH_THEME=""
else
  ZSH_THEME="spaceship"
fi

plugins=(
  git
  kubectl
  history-substring-search
  colored-man-pages
  zsh-syntax-highlighting
  terraform
)

source $ZSH/oh-my-zsh.sh

# Spaceship
SPACESHIP_PROMPT_ORDER=(
  user
  dir
  host
  git
  golang
  venv
  kubectl
  terraform
  line_sep
  exit_code
  char
)
SPACESHIP_HOST_SHOW=true
SPACESHIP_DIR_TRUNC=0
SPACESHIP_DIR_COLOR=37
SPACESHIP_DIR_TRUNC_REPO=false
SPACESHIP_KUBECTL_SHOW=true
SPACESHIP_KUBECTL_CONTEXT_SHOW=true
SPACESHIP_KUBECTL_CONTEXT_COLOR=166
SPACESHIP_KUBECTL_VERSION_SHOW=false

[[ -n $PROMPT_STARSHIP ]] && eval "$(starship init zsh)"

# Disable the % of EOL in a partial line
export PROMPT_EOL_MARK=''
export EDITOR=vim

alias cdp="cd ~/projects"
alias cdg="cd ~/go/src/github.com/NissesSenap"
alias code=code-insiders

cheat () {
  curl cht.sh/$1
}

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

# oh-my-zsh already runs compinit; bashcompinit is for the bash-style scripts below
autoload -U +X bashcompinit && bashcompinit
for f in ~/.local/completion/*; do source $f; done
