# Install Monokoi font.
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/Mononoki.zip
unzip Mononoki.zip -d Mononoki 

mkdir -p ~/.local/share/fonts/custom
cp Mononoki/*.ttf ~/.local/share/fonts/custom
chmod 644 ~/.local/share/fonts/custom/*
fc-cache -v

rm -rf *Mononoki*
