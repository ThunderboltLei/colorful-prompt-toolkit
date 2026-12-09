# prompt-nodejs.zsh

export RUSTUP_HOME="/opt/rust/rustup"
export CARGO_HOME="/opt/rust/cargo"
export PATH="$CARGO_HOME/bin:$PATH"

export RUSTUP_DIST_SERVER="https://rsproxy.cn"
export RUSTUP_UPDATE_ROOT="https://rsproxy.cn/rustup"

# 替换为你希望存放插件的目录
export CARGO_TOOLS_HOME="/opt/rust/cargo-tools"
export PATH="$CARGO_TOOLS_HOME/bin:$PATH"

// esp32-c3 开发版安装环境时，创建此文件。参考：嵌入式 Rust 06：ESP32-C3 Rust 开发环境搭建
[[ -f "$HOME/export-esp.sh" ]] && source "$HOME/export-esp.sh" || echo "🔔 注意：export-esp.sh 不存在，若需要此文件，请参考：嵌入式 Rust 06：ESP32-C3 Rust 开发环境搭建.pdf ！"