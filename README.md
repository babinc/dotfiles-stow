# Dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Setup on a new machine

```bash
# Install stow
sudo apt install stow

# Clone this repo
git clone git@github.com:YOUR_USERNAME/dotfiles.git ~/dotfiles

# Install all configs
cd ~/dotfiles
stow nvim tmux i3 kitty polybar rofi i3status zsh git

# Or install selectively
stow nvim zsh
```

## Packages

| Package | Creates symlinks for |
|---------|---------------------|
| nvim | `~/.config/nvim/` |
| tmux | `~/.config/tmux/` |
| i3 | `~/.config/i3/` |
| kitty | `~/.config/kitty/` |
| polybar | `~/.config/polybar/` |
| rofi | `~/.config/rofi/` |
| i3status | `~/.config/i3status/` |
| zsh | `~/.zshrc` |
| git | `~/.gitconfig` |

## Adding new configs

```bash
# Create the package structure
mkdir -p ~/dotfiles/newpkg/.config/newpkg

# Move your config
mv ~/.config/newpkg/* ~/dotfiles/newpkg/.config/newpkg/

# Create symlinks
cd ~/dotfiles && stow newpkg
```

## Removing a package

```bash
cd ~/dotfiles && stow -D packagename
```
