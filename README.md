# dotfiles

## Required Installations
* A Nerd Font (used FiraCode initially)
* zsh (for Linux)
* ghostty (for Mac)
* starship
* eza
* zsh-autosuggestions
* zsh-syntax-highlighting

## Getting Started

#### Fonts (on Mac)

  1. Navigate to NerdFonts website.
  2. Download fonts
  3. Open Font book
  4. Open folder with downloaded fonts and select all `.ttf` files associated
  with a single font (mine had suffixs like `-bold`, `-light`, `-retina`, etc)
  5. Drag and drop selected files to font book window
  6. Set the downloaded font as the font used for your terminal profile

#### Link Theme Configs

For Linux

```
mkdir -p ~/.config/eza
```

For mac

```
mkdir -p ~/.config/{eza, ghostty}
```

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


#### Ghostty

Recommended for use on Mac since Mac stock terminal does not render powerline
very well

If you ssh into another computer you may find it doesn't properly operate when
using ghostty. This because the comptuer doesn't know the ghostty config / data
Run the following command to pipe the ghostty terminal data to the remote computer

```
infocmp -x xterm-ghostty | ssh user@host -- tic -x -
```

Replace `user@host` with the actual user and host names

On the remote computer the info should live at `~/.terminfo`

## Using Stow

[Quick Explanation](https://brandon.invergo.net/news/2012-05-26-using-gnu-stow-to-manage-your-dotfiles.html)

**NOTE:** I'm pretty sure when running stow commands you should always be in the dotfiles directory

### Mac bootstrap stow

```
/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
```
```
brew install stow
```

### View Stowed Files
**NOTE:** Currently this needs to be run at the top level of a directory to find the linkage.
At some point I would like to rewrite so that no matter where a user is in any directory they
will be able to see all dotfile linkages
```
find -lname '*dotfiles*' -printf '%P -> %l\n'
```

### Flags for Stow Dry Run
```
-nv
```

## VS Code Stow commands by OS

VS code setting are stored in different file location by OS. So each OS needs a different command to instruct stow on
where to put the settings file

#### Work VS Code

```
stow --target=$HOME/.config vscode --ingore='settings.json'
```

#### Mac VS Code stow/unstow
```
stow --target=$HOME/Library/Application\ Support vscode
```

```
stow -D --target=$HOME/Library/Application\ Support vscode
```

#### Linux VS Code stow/unstow
```
stow --target=$HOME/.config vscode
```

```
stow -D --target=$HOME/.config vscode
```

#### Bashrc

For work DO NOT stow bash package. Instead source from dotfiles directory. Add the
following code in work's .bashrc
```
source ./dotfiles/bash/.bashrc
```

## Git Auth

SSH was too confusing and might not be ideal for work scenario.
Instead I'm using a [locally stored](https://git-scm.com/book/en/v2/Git-Tools-Credential-Storage) [personal access token](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/creating-a-personal-access-token)
That storage setting is set in the local .gitconfig file for the specific dotfiles repo. NOT stored in the ~/.gitconfig file
