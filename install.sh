#!/bin/sh

if ! [ -x "$(command -v brew)" ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

brew bundle

if [ ! -d ~/.oh-my-zsh ]; then
	sh -c "$(curl -fsSL https://raw.githubusercontent.com/robbyrussell/oh-my-zsh/master/tools/install.sh)"
fi

path=$(pwd)

ln -sf $path/.default-npm-packages ~/
ln -sf $path/.mise.toml ~/
ln -sf $path/.vimrc ~/
ln -sf $path/.zshrc ~/

mkdir -p ~/.config/husky
ln -sf $path/.config/husky/init.sh ~/.config/husky/init.sh

mkdir -p ~/.config/git
ln -sf $path/.config/git/config ~/.config/git/config
ln -sf $path/.config/git/plancraft_config ~/.config/git/plancraft_config

ln -sf $path/.config/starship.toml ~/.config/starship.toml

# Apply macOS preferences
if [ "$(uname)" = "Darwin" ]; then
  sh "$path/macos.sh"
fi

