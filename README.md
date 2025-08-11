# dotfiles

```
git clone https://github.com/szabolcsdombi/dotfiles.git ~/dotfiles
cd ~/dotfiles
sudo pacman -S --needed - < pkglist.txt
stow applications bin dunst ghostty git gtk i3 lazygit mime mpv nvim picom superfile tmux x11 xdg zsh
sudo cp -r system/* /
python -m venv ~/venv
chsh -s /usr/bin/zsh
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
```

Refresh package list: `pacman -Qqen > pkglist.txt`

- Ctrl+C during the 3s sleep on tty1 skips startx.
- Ctrl+Alt+Backspace kills X, Ctrl+Alt+F2 for tty2.

## termux

```
termux-setup-storage
pkg install -y git
git clone https://github.com/szabolcsdombi/dotfiles.git ~/dotfiles
cd ~/dotfiles
xargs pkg install -y < pkglist-termux.txt
rm -rf ~/.termux
mkdir -p ~/.cache ~/.config
stow bin git lazygit nvim tmux zsh termux
curl -sLo $TMPDIR/font.zip https://github.com/ryanoasis/nerd-fonts/releases/latest/download/RobotoMono.zip
unzip -p $TMPDIR/font.zip RobotoMonoNerdFontMono-Regular.ttf > ~/.termux/font.ttf
termux-reload-settings
nvim --headless +qa
python -m venv ~/venv
chsh -s zsh
```
