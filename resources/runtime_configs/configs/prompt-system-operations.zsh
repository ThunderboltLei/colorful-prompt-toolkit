#!/bin/zsh

### MyStudios
export MyStudios="/Users/raymondlei/Studios"

# Description: 当执行 clear 或 history-c 时，清空提示符结束标记
# Params:
#   param1: 
#   param2: 
# Result: 
# 
_cpt_clear() {
    unset G_ZSH_LAST_COMMAND_START
    unset G_PROMPT_EOL_MARK
    unset G_ZSH_COMMAND_DURATION
    command clear
}


_cpt_clean_history() {
    # 清除记录
    fc -p

    _cpt_clear
}


# Description: brew 清理操作的函数
# Params:
#   param1: 
#   param2: 
# Result: 
# 
_cpt_brew_reset_update_lock() {
    printf "${GREEN} >>> ${RED}${BOLD} Running brew cleanup: ${RESET}\n"
    brew cleanup
    brew cleanup --prune=all

    printf "${GREEN} >>> ${RED}${BOLD} Listing lock files: ${RESET}\n"
    ls -la "$(brew --prefix)/var/homebrew/locks/"

    printf "${GREEN} >>> ${RED}${BOLD} Removing update lock: ${RESET}\n"
    rm -f "$(brew --prefix)/var/homebrew/locks/update"

    printf "${GREEN} >>> ${RED}${BOLD} Done.${RESET}\n"
}


# Description: 检索当前目录下的文件夹列表和文件列表
# Params:
#   param1: 
#   param2: 
# Result: 
# 
_cpt_list() {
    {
        local CPT_PATH="$1"
        if [[ -z "${CPT_PATH}" ]]; then
            CPT_PATH="./"
        fi
        if [[ "${CPT_PATH}" != */ ]]; then
            CPT_PATH="${CPT_PATH}/"
        fi
        # 定义颜色变量
        local RED='\033[0;31m'
        local GREEN='\033[0;32m'
        local YELLOW='\033[1;33m'
        local BLUE='\033[0;34m'
        local CYAN='\033[0;36m'
        local RESET='\033[0m'
        local BOLD='\033[1m'

        printf "${GREEN} >>> ${RED}${BOLD}Directory List:${RESET}\n"
        ([[ -n `ls -ld -- $CPT_PATH*(N/) 2>/dev/null` ]] && ls -ld -- $CPT_PATH*(N/) | sort -k6r -k7r -k8r -k9r || printf "No Directory Here ...\n"); # 先列目录
        echo;
        printf "${GREEN} >>> ${CYAN}${BOLD}Document List:${RESET}\n";
        ([[ -n `ls -ld -- $CPT_PATH*(N.) 2>/dev/null` ]] && ls -ld -- $CPT_PATH*(N.) | sort -k6r -k7r -k8r -k9r || printf "No Document Here ...\n"); # 再列文件
    } 2>/dev/null | grep -v '^total'
}

# 需要两个参数:
# 1 为颜色, 2 为要输出的语句
# 定义颜色输出函数
_print_color() {
    local color_code=$1
    local message=$2
    echo -e "\n\033[${color_code}m${message}\033[0m"
}