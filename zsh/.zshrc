# Created for 5.9
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Adds the ability to use arrow keys to select suggetsion menu 
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select

# Don't put duplicate lines or lines starting with space in the history.
export HISTCONTROL=ignoreboth

# Append to the history file immediately rather than overwriting it
shopt -s histappend

# After every command, append to history. We do not reload.
# We want a session to maintain only its recent commands
export PROMPT_COMMAND="history -a; $PROMPT_COMMAND"

# Aliases
alias ls='eza --icons --group-directories-first'
alias ll='eza -l --icons --group-directories-first --git'
alias la='eza -a --icons --group-directories-first --git'
alias lt='eza --tree --level=2 --icons'
eval "$(starship init zsh)"

# Load all .zsh files from the config directory
if [ -d "$HOME/.config/zsh" ]; then
  for config_file in "$HOME/.config/zsh/"*.zsh(N); do
    source "$config_file"
  done
  unset config_file
fi

