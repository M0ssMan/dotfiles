export PATH="$PATH:~/dev/dotfiles/bin"

# Load work profile if it exists
if [ -f "$HOME/dev/dotfiles/.zprofile-work" ]; then
    source "$HOME/dev/dotfiles/.zprofile-work"
fi
