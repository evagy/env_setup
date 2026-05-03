# env_setup 默认 zsh 配置
export ZSH="$HOME/.oh-my-zsh"

export PATH="$HOME/bin:/usr/local/bin:$PATH"

if [ -f "$HOME/.gitconfig" ]; then
  source "$HOME/.gitconfig"
fi
