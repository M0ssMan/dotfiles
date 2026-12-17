# Created for 5.9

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

# Explicity set where eza should look for its config (ie: theme.yml) file
# Needs this for mac since eza defaults to looking in ~/Library/Application Support/eza/
export EZA_CONFIG_DIR="$HOME/.config/eza"

# Default use vim. Fallback to nano
export EDITOR="$(command -v vim || command -v nano)"
# For historical reasons VISUAL is usually checked before EDITOR
export VISUAL="$EDITOR"

# On Mac, brew installs go in /opt/homebrew/share on Apple Silicon
# Linux distros use /usr/share
# MacOS protects /usr/share path with System Integrity Protection
# Change dir path based on the OS
if [[ "$OSTYPE" == darwin* ]]; then
  plugin_dir="$(brew --prefix)/share"
else
  plugin_dir="/usr/share"
fi

source "$plugin_dir/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$plugin_dir/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"  # keep this last

# Aliases
alias ls='eza --icons --group-directories-first'
alias ll='eza -l --icons --group-directories-first --git'
alias lla='eza -l -a --icons --group-directories-first --git'
alias la='eza -a --icons --group-directories-first --git'
alias lt='eza --tree --level=2 --icons'
alias lta='eza -a --tree --level=2 --icons'
eval "$(starship init zsh)"
