# dotfiles

## Required Installations
* A Nerd Font (used FiraCode initially)
* zsh (for Linux)
* homebrew (for Mac)
* ghostty (for Mac)
* starship
* eza
* zsh-autosuggestions
* zsh-syntax-highlighting

> [!NOTE]
> Use homebrew to install ghostty, starship, eza, and zsh plugins

## Getting Started

#### Fonts (on Mac)

  1. Navigate to NerdFonts website.
  2. Download fonts
  3. Open Font book
  4. Open folder with downloaded fonts and select all `.ttf` files associated
  with a single font (mine had suffixs like `-bold`, `-light`, `-retina`, etc)
  5. Drag and drop selected files to font book window
  6. Set the downloaded font as the font used for your terminal profile

### Add Configuration Folders

For Linux

```
mkdir -p ~/.config/{eza, git}
```

For mac

```
mkdir -p ~/.config/{eza, ghostty, git}
```

#### Link Theme Configs

Link Commands:

```
ln -s ~/Code/dotfiles/starship/.config/starship.toml ~/.config/
```

```
ln -s ~/Code/dotfiles/eza/.config/eza/theme.yml ~/.config/eza/
```

Only for Mac

```
ln -s ~/Code/dotfiles/ghostty/config ~/.config/ghostty/config
```

#### Add to Shell Config Files

Using the `.zprofile.example` and `.zshrc.example` Copy and paste the provided
code snippets into the actual `.zprofile` and `.zshrc` files


### Git Setup

Copy chosen code snippets from `.gitconfig.example`

#### Add OS global gitignore

Mac (example)

```
cp ~/Code/dotfiles/git/.gitignore-mac ~/.config/git/ignore
```

#### Ghostty

Recommended for use on Mac since Mac stock terminal does not render powerline
very well

If you ssh into another computer you may find it doesn't properly operate when
using ghostty. This because the comptuer doesn't know the ghostty config / data
Run the following command to pipe the ghostty terminal data to the remote computer

[Ghostty ssh Details](https://ghostty.org/docs/features/ssh)

```
infocmp -x xterm-ghostty | ssh user@host -- tic -x -
```

Replace `user@host` with the actual user and host names

On the remote computer the info should live at `~/.terminfo`

#### Using Stow

Current thoughts are, I might just abandon this use and run my own shell scripts
for this. I don't think I have enough config files or a complicated enough use
case to use this. As a bonus, I won't have to maintain a complex directory heirarchy.

[Stow Instructions](./stow_instructions.md)
