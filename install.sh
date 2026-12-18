sudo apt update
sudo apt upgrade

sudo apt install $(cat ./apt-packages.txt)

# Bashrc
mv -v ~/.bashrc ~/.bashrc.bak
ln -s ~/.dotfiles/.bashrc ~/.bashrc

# Git Config
mv -v ~/.gitconfig ~/.gitconfig.bak
ln -s ~/.dotfiles/.gitconfig ~/.gitconfig

# Install Node
wget https://nodejs.org/dist/v22.2.0/node-v22.2.0-linux-x64.tar.xz
sudo tar -xvf node-v22.2.0-linux-x64.tar.xz -C /usr/local
rm node-v22.2.0-linux-x64.tar.xz

# Nvim 13.0 Installation
curl -LO https://github.com/neovim/neovim/releases/download/v0.13.0/nvim-linux-x86_64.tar.gz
tar -xzf nvim-linux-x86_64.tar.gz
sudo -v /usr/local/nvim-linux64 /usr/local/nvim-linux64.bak
sudo cp -rv nvim-linux-x86_64 /usr/local/nvim-linux64
rm -rfv nvim-linux-x86_64.tar.gz nvim-linux-x86_64
mv -v ~/.config/nvim ~/.config/nvim.bak
git submodule init
git submodule update
mkdir -p ~/.config
ln -s ~/.dotfiles/.config/nvim ~/.config/nvim

# Tmux Installation
mv -v ~/.tmux.conf ~/.tmux.conf.bak
mv -v ~/.tmux/plugins/tpm ~/.tmux/plugins/tmp.bak
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
ln -s ~/.dotfiles/.tmux.conf ~/.tmux.conf

# I3 installation
mv -v ~/.config/i3 ~/.config/i3.bak
ln -s ~/.dotfiles/.config/i3 ~/.config/i3
