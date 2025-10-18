export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

# plugins
plugins=(git kube-ps1)

source $ZSH/oh-my-zsh.sh
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# secretive
export SSH_AUTH_SOCK=/Users/rgeorge/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh

# fzf
source <(fzf --zsh)

# k8s aliases
k() { kubectl "$@"; }
kg() { kubectl get "$@"; }
kd() { kubectl describe "$@"; }
ka() { kubectl apply "$@"; }
kpf() { kubectl port-forward "$@"; }
kc() { kubectl config current-context; }
kns() { kubectl config set-context $(kubectl get current-context) --namespace="$@"; }
kcontext() { if [ $# -eq 0 ]; then kubectl config current-context; echo "---"; kubectl config view | yq -r ".context[].name"; else kubectl config use-context $1; fi; }
kcns() { kubectl config view --minify --output 'jsonpath={..namespace}' }

# bat
alias bat='bat -P --style=auto --theme=Dracula'
alias cat='bat -p'


function kctx() {
  name=$(kubectl config get-contexts -o name | fzf -q "${1}")
  if [[ $name == "" ]]; then
    echo "No context selected"
    return
  fi
  kubectx "${name}"
}
