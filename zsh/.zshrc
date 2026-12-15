export TERMINAL=ghostty
export EDITOR=nvim
export VIRTUAL_ENV_DISABLE_PROMPT=1

HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=10000
setopt extended_history hist_expire_dups_first hist_ignore_dups hist_ignore_space hist_verify share_history
setopt interactive_comments rmstarsilent prompt_subst
unsetopt auto_remove_slash
ZLE_REMOVE_SUFFIX_CHARS=''

autoload -Uz select-word-style && select-word-style whitespace

autoload -Uz compinit && compinit -d ~/.cache/zcompdump
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list ''

bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[h' backward-char
bindkey '^[j' down-line-or-beginning-search
bindkey '^[k' up-line-or-beginning-search
bindkey '^[l' forward-char
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

git_prompt() {
  local b
  b=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null) || return
  local d=''
  [[ -n $(git status --porcelain 2>/dev/null | head -1) ]] && d=' %F{yellow}✗'
  print -n " %F{blue}git:(%F{red}$b%F{blue})$d%f"
}
PROMPT='%B%(?:%F{green}➜:%F{red}➜)  %F{cyan}%c%f$(git_prompt)%b '

alias ls='ls --color=auto'
alias l='ls -lah'
alias grep='grep --color=auto'
alias lg='lazygit'
alias venv='source ~/venv/bin/activate'
alias python='python3'
alias chrome-update='(cd /tmp && rm -rf google-chrome && git clone https://aur.archlinux.org/google-chrome.git && cd google-chrome && makepkg -si)'

if [[ -d ~/bin ]]; then
  export PATH="$HOME/bin:$PATH"
fi

if [[ -f ~/.zshrc.local ]]; then
  source ~/.zshrc.local
fi
