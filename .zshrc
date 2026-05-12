# Prompt
eval "$(starship init zsh)"

# Better cd
eval "$(zoxide init zsh)"

# Autosuggestions
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory
setopt sharehistory
setopt hist_ignore_dups
setopt hist_ignore_space

# Completion
autoload -Uz compinit
compinit

# Icons / modern ls
alias ls='eza --icons=always --group-directories-first'
alias ll='eza -lah --icons=always --group-directories-first --git'
alias la='eza -la --icons=always --group-directories-first'
alias tree='eza --tree --icons=always --group-directories-first'

# Quality of life
alias cat='bat'
alias cd='z'

# Pretty ls/eza
alias ls='eza --icons=always --group-directories-first'
alias ll='eza -lah --icons=always --group-directories-first --git'
alias la='eza -la --icons=always --group-directories-first'

# Tree views
alias lt='eza --tree --icons=always --group-directories-first'
alias lta='eza --tree -a --icons=always --group-directories-first'
alias ltl='eza --tree -lah --icons=always --group-directories-first --git'

# Limit tree depth
alias lt1='eza --tree --level=1 --icons=always --group-directories-first'
alias lt2='eza --tree --level=2 --icons=always --group-directories-first'
alias lt3='eza --tree --level=3 --icons=always --group-directories-first'

fastfetch
autoload -U colors && colors

PROMPT='%F{blue}[%f%~%F{blue}]%f %F{yellow}λ%f '
