# Created for 5.9
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Adds the ability to use arrow keys to select suggetsion menu
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select

# Where to save history, and how much
HISTFILE=~/.zsh_history
HISTSIZE=10000      # lines kept in memory
SAVEHIST=10000      # lines saved to the file

setopt HIST_IGNORE_DUPS     # skip consecutive duplicates
setopt HIST_IGNORE_SPACE    # skip commands starting with a space

setopt INC_APPEND_HISTORY   # write each command to the file immediately
unsetopt SHARE_HISTORY      # don't pull other sessions' commands into this one

# Default use vim. Fallback to nano
export EDITOR="$(command -v vim || command -v nano)"
# For historical reasons VISUAL is usually checked before EDITOR
export VISUAL="$EDITOR"

# Aliases
alias ls='eza --icons --group-directories-first'
alias ll='eza -l --icons --group-directories-first --git'
alias lla='eza -l -a --icons --group-directories-first --git'
alias la='eza -a --icons --group-directories-first --git'
alias lt='eza --tree --level=2 --icons'
alias lta='eza -a --tree --level=2 --icons'
eval "$(starship init zsh)"
