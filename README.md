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
