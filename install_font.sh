# Install Monokoi font.
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/SourceCodePro.zip
unzip SourceCodePro.zip -d SourceCodePro 

mkdir -p ~/.local/share/fonts/custom
cp SourceCodePro/*.ttf ~/.local/share/fonts/custom
chmod 644 ~/.local/share/fonts/custom/*
fc-cache -v

rm -rf *SourceCodePro*
