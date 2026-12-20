# Note for installing tmux packages.
Press CRTL-B followed by I to install plugins found in the `.tmux.conf` dotfile.

# Installing TexLive
```
cd /tmp
wget https://mirror.ctan.org/systems/texlive/tlnet/install-tl-unx.tar.gz
zcat < install-tl-unx.tar.gz | tar xf - # note final - on that command line
cd install-tl-2*
sudo perl ./install-tl --no-interaction # as root or with writable destination
```

# Installing RClone

- Install RClone with `sudo -v ; curl https://rclone.org/install.sh | sudo bash`
- Run `rclone config` and follow installation guidelines for dropbox at https://rclone.org/dropbox/. Name the remote `dropbox`.
- Ensure that `~/Dropbox` exists.
- Check that `~/.config/systemd` exists and points to `~/.dotfiles/.config/systemd`. If not run `ln -s ~/.dotfiles/.config/systemd ~/.config/systemd`.
- Reload the daemon, enable the service, and check that the service runs with
```
systemctl --user daemon-reload
systemctl --user enable --now rclone-dropbox.service
systemctl --user status rclone-dropbox.service
```

# Install Tree Sitter CLI
This is required for nvim-treesitter to work.

```
wget https://github.com/tree-sitter/tree-sitter/releases/download/v0.27.3/tree-sitter-cli-linux-x64.zip
unzip tree-sitter-cli-linux-x64.zip
sudo mv tree-sitter /usr/local/bin/
sudo chmod +x /usr/local/bin/tree-sitter
rm -rf *tree-sitter*
```

# Install Wezterm
- Download deb package with `https://github.com/wezterm/wezterm/releases/download/20240203-110809-5046fc22/wezterm-20240203-110809-5046fc22.Debian12.deb`
- Install with `sudo dpkg -i 20240203-110809-5046fc22/wezterm-20240203-110809-5046fc22.Debian12.deb`
- Link config to home directory with `ln -s ~/.dotfiles/.wezterm.lua ~/.wezterm.lua`
