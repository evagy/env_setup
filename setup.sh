#!/bin/bash
set -e

# =========================================
# macOS development environment setup script
# Features:
# - Homebrew + Command Line Tools
# - Git / GitHub CLI
# - Node + nvm + Yarn
# - Python 3 + pipx + virtual environment
# - Docker
# - VSCode + code command
# - zsh configuration + SSH key
# =========================================

echo "==> Starting macOS development environment setup"

# -------------------------
# 1️⃣ Install Homebrew
# -------------------------
echo "==> Installing Homebrew"
if ! command -v brew &>/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  echo "Homebrew is already installed, skipping"
fi

# -------------------------
# 2️⃣ Install core developer tools
# -------------------------
echo "==> Installing core tools: Git, wget, curl, gh, nvm, python3"
brew install git wget curl gh nvm python3

# -------------------------
# 3️⃣ Configure nvm + Node
# -------------------------
echo "==> Configuring nvm and Node"
mkdir -p ~/.nvm

# Configure zsh to load nvm
if ! grep -q "NVM_DIR" ~/.zshrc; then
cat << 'EOF' >> ~/.zshrc

# Load nvm
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
EOF
fi
source ~/.zshrc

# Install Node LTS
nvm install --lts
nvm alias default lts/*
nvm use --lts
echo "Node: $(node -v), npm: $(npm -v)"

# -------------------------
# 4️⃣ Install Yarn
# -------------------------
echo "==> Installing Yarn"
brew install yarn
echo "Yarn: $(yarn -v)"

# -------------------------
# 5️⃣ Configure Git
# -------------------------
echo "==> Configuring Git"
read -p "Enter your Git username: " git_user
read -p "Enter your Git email: " git_email

git config --global user.name "$git_user"
git config --global user.email "$git_email"
git config --global init.defaultBranch main
git config --global core.autocrlf input
git config --global core.editor nano

# Git aliases
git config --global alias.st status
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.df diff
git config --global alias.lg "log --oneline --graph --decorate --all"
git config --global alias.last "log -1 HEAD"
echo "Git configuration complete"

# -------------------------
# 6️⃣ Configure SSH key (optional)
# -------------------------
echo "==> Configuring SSH key (optional)"
if [ ! -f ~/.ssh/id_ed25519 ]; then
  ssh-keygen -t ed25519 -C "$git_email" -f ~/.ssh/id_ed25519 -N ""
  echo "SSH key generated and copied to clipboard"
  cat ~/.ssh/id_ed25519.pub | pbcopy
  echo "Add it to GitHub: https://github.com/settings/keys"
else
  echo "SSH key already exists, skipping"
fi

# -------------------------
# 7️⃣ GitHub CLI login
# -------------------------
echo "==> Logging into GitHub CLI"
echo "Please follow the browser prompts to complete login"
gh auth login

# -------------------------
# 8️⃣ Install VSCode + configure code command
# -------------------------
echo "==> Installing VSCode"
brew install --cask visual-studio-code

# Configure code command
if [ ! -f /usr/local/bin/code ]; then
  ln -s "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" /usr/local/bin/code
fi

# Optional alias vscode
if ! grep -q "alias vscode" ~/.zshrc; then
  echo 'alias vscode="code"' >> ~/.zshrc
fi

# -------------------------
# 9️⃣ Install Docker
# -------------------------
echo "==> Installing Docker Desktop"
brew install --cask docker
echo "Please open Docker Desktop manually and complete the setup"

# -------------------------
# 🔟 Configure Python + pipx
# -------------------------
echo "==> Configuring Python 3 + pipx"
python3 --version
python3 -m pip install --upgrade pip setuptools wheel
pipx ensurepath
mkdir -p ~/venvs
echo "Python configuration complete"

# -------------------------
# 1️⃣1️⃣ Configure PATH / zsh environment
# -------------------------
echo "==> Configuring zsh PATH"
if ! grep -q "export PATH=\"\$HOME/.nvm/bin:\$PATH\"" ~/.zshrc; then
  echo 'export PATH="$HOME/.nvm/bin:$PATH"' >> ~/.zshrc
fi
source ~/.zshrc

# -------------------------
# -------------------------
# ✅ Done
# -------------------------
echo "========================================"
echo "==> Development environment setup is complete!"
echo "Please restart your terminal to ensure Node, Yarn, Python, Git, VSCode, and Docker are available"
echo "----------------------------------------"
echo "Recommended steps:"
echo "1. Open VSCode and install your favorite extensions"
echo "2. Open Docker Desktop and finish initialization"
echo "3. Verify Node / npm / yarn / python3 / git / code"
echo "========================================"