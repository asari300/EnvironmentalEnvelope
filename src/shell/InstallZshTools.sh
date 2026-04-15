# 1. Zshと軽量プラグインのインストール
sudo apt update
sudo apt install zsh zsh-autosuggestions zsh-syntax-highlighting neovim git -y

# 2. Starshipのインストール (SSL証明書エラー回避)
wget --no-check-certificate https://github.com/starship/starship/releases/latest/download/starship-x86_64-unknown-linux-gnu.tar.gz
tar -xzf starship-x86_64-unknown-linux-gnu.tar.gz
sudo mv starship /usr/local/bin/
rm starship-x86_64-unknown-linux-gnu.tar.gz

# 3. Zellijのインストール (Rust製のモダンなマルチプレクサ。SSLエラー回避)
wget --no-check-certificate https://github.com/zellij-org/zellij/releases/latest/download/zellij-x86_64-unknown-linux-musl.tar.gz
tar -xzf zellij-x86_64-unknown-linux-musl.tar.gz
sudo mv zellij /usr/local/bin/
rm zellij-x86_64-unknown-linux-musl.tar.gz

# 4. Oh My Zsh の軽量インストール
mkdir -p ~/.sh
export ZSH="$HOME/.sh/oh-my-zsh"
curl -k -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh | sh -s -- --unattended

