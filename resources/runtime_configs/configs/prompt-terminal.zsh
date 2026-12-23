#!/bin/zsh

### terminal

# 让程序去系统自带的位置找数据库
export TERMINFO=/usr/share/terminfo

# 不区分大小写
autoload -Uz compinit && compinit -u
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} l:|=* r:|=*'


