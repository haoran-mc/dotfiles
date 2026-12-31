# env ##############################################
export PATH=$HOME/.local/bin:$PATH
export PATH=$HOME/.vector/bin:$PATH

# nvim
export NVIM_PATH=/usr/local/nvim-macos
export PATH=$NVIM_PATH/bin:$PATH

# java
# export JAVA_HOME=/usr/local/java/jdk1.8.0_201
export JAVA_HOME=/Library/Java/JavaVirtualMachines/jdk-17.0.5.jdk/Contents/Home
export CLASSPATH=.:$JAVA_HOME/lib/dt.jar:$JAVA_HOME/lib/tools.jar
export PATH=$JAVA_HOME/bin:$PATH

# python
export PYTHONPATH=/usr/bin/python3
export PYTHONPATH=$PYTHONPATH:$HOME/.pyenv/versions/3.9.16/lib/python3.9/site-packages
export PYENV_ROOT=$HOME/.pyenv
export PATH=$HOME/.pyenv/shims:$PATH

# golang
export GOROOT=/usr/local/go
export GOPATH=$HOME/go
export GOBIN=$GOPATH/bin
export PATH=$GOBIN:$GOROOT/bin:$PATH
export GO111MODULE=on
export GOPROXY=https://goproxy.io,direct
#export GOPROXY=https://mirrors.aliyun.com/goproxy
#export GOPROXY=https://goproxy.cn

# rust
export PATH=$HOME/.cargo/bin:$PATH

# llvm
export PATH=/opt/homebrew/opt/llvm/bin:$PATH

# lua
export LUA_PATH="./?.lua;;"

# 安装 emacs 时，需要 pyenv 依赖
export EMACS_PATH=/Applications/Emacs.app/Contents/MacOS
export PATH=$EMACS_PATH:$EMACS_PATH/bin:$PATH

# 取消 tldr 自动更新
export TLDR_AUTO_UPDATE_DISABLED=true

# 取消 brew 自动更新
export HOMEBREW_NO_AUTO_UPDATE=true

# 使用自己的 ranger 配置
export RANGER_LOAD_DEFAULT_RC=false

# ripgrep configuration file
export RIPGREP_CONFIG_PATH=$HOME/dotfiles/.ripgreprc

# You may need to manually set your language environment
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8
# export LANG=zh_CN.UTF-8

# opencode
export PATH=/Users/haoran/.opencode/bin:$PATH


# 非交互式登录 Shell 只需要 fzf 的路径，快捷键由 .zshrc 加载
if [[ ! -o interactive && -f ~/.fzf.zsh && ":$PATH:" != *":$HOME/.fzf/bin:"* ]]; then
    export PATH="$PATH:$HOME/.fzf/bin"
fi
