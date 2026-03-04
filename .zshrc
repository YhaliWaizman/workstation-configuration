# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

if [[ -f "/opt/homebrew/bin/brew" ]] then
  # If you're using macOS, you'll want this enabled
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Set the directory we want to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit
source "${ZINIT_HOME}/zinit.zsh"

# Add auto-completion for kubectl.
[[ $commands[kubectl] ]] && source <(kubectl completion zsh)

# Customization for the AWS theme in oh-my-zsh.
ZSH_THEME_AWS_PROFILE_PREFIX=""
ZSH_THEME_AWS_PROFILE_SUFFIX=""
ZSH_THEME_AWS_DIVIDER="🎡"
ZSH_THEME_AWS_REGION_PREFIX=""
ZSH_THEME_AWS_REGION_SUFFIX=""
SHOW_AWS_PROMPT=true

# Include Terraform workspace in the shell prompt.
RPROMPT='$(tf_prompt_info)'$RPROMPT
ZSH_THEME_TF_PROMPT_PREFIX=""
ZSH_THEME_TF_PROMPT_SUFFIX="🎢"

# Include Kubernetes information in the shell prompt.
# Hide it on shell startup using kubeoff.
PROMPT='$(kube_ps1)'$PROMPT
#kubeoff

# Add in Powerlevel10k
zinit ice depth=1; zinit light romkatv/powerlevel10k

# Add in zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab

# Add in snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

# Load completions
autoload -Uz compinit && compinit

zinit cdreplay -q

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Source - https://stackoverflow.com/a
# Posted by Stephane Chazelas, modified by community. See post 'Timeline' for change history
# Retrieved 2025-11-26, License - CC BY-SA 4.0

shift-arrow() {
  ((REGION_ACTIVE)) || zle set-mark-command
  zle $1
}


shift-left()  shift-arrow backward-char
shift-right() shift-arrow forward-char
shift-up()    shift-arrow up-line-or-history
shift-down()  shift-arrow down-line-or-history

zle -N shift-left
zle -N shift-right
zle -N shift-up
zle -N shift-down



# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region
bindkey '^[[3~' delete-char
bindkey ';5C' forward-word
bindkey ';5D' backward-word
bindkey ';6C' forward-word-match
bindkey ';6D' backward-word-match
bindkey ';2A' shift-up
bindkey ';2B' shift-down
bindkey ';2C' shift-right
bindkey ';2D' shift-left

# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# Aliases
alias ls='ls --color'
alias vim='nvim'
alias c='clear'
alias n="nvim"
alias g='git'
alias gfp='git fetch | git pull'
alias please='sudo $(fc -ln -1)'
alias grep='grep --color=auto'
alias assume="source /usr/bin/assume"
alias restart="source ~/.zshrc | exec zsh"
alias zshrc="vim ~/.zshrc"
alias kubectl=kubecolor
alias igohr-Developer='assume "Pink-Cyclemen-DigitalPink-PRD-001/General-Developer-PS" && kubectx "hr-eks-Developer"'
alias igodev-Developer='assume "Turkiz-Starfish-Digital-DEV-001/General-Developer-PS" && kubectx "dev-eks-Developer"'
alias igopr-preview-Developer='assume "Turkiz-Starfish-Digital-DEV-001/General-Developer-PS" && kubectx "pr-preview-Developer"'
alias igoapigee-Developer='assume "Turkiz-Starfish-DigitalIfrastructure-PRD-001/General-Developer-PS" && kubectx "apigee-eks-Developer"'
alias igoinfra-Developer='assume "Turkiz-Starfish-DigitalIfrastructure-PRD-001/General-Developer-PS" && kubectx "infra-eks-Developer"'
alias ll='ls -als'
alias gps='git push --set-upstream origin $(git symbolic-ref --short HEAD)'

# Shell integrations
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

# Auto-start or attach tmux session
if command -v tmux &> /dev/null; then
  # Skip if already inside tmux or in VS Code integrated terminal
  if [ -z "$TMUX" ] && [ -z "$TERM_PROGRAM" ]; then
    # attach to an existing session, create one if none exist
    tmux attach -t main || tmux new -s main
  fi
fi


. "$HOME/.local/share/../bin/env"
