export PATH="$PATH:~/dev/dotfiles/bin"

# Load work profile if it exists
if [ -f "$HOME/.zprofile-work" ]; then
    source "$HOME/.zprofile-work"
fi
