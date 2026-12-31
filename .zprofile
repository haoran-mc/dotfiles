eval "$(/opt/homebrew/bin/brew shellenv)"

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.zsh 2>/dev/null || :


# Emacs 通过 zsh -lc 导入环境变量，非交互式登录 Shell 不读 .zshrc，在这里加载 env.zsh
# 交互式终端在 .zshrc 中加载，兼容非登录 Shell 和手动 source ~/.zshrc
if [[ ! -o interactive ]]; then
    source ~/dotfiles/env.zsh
fi
