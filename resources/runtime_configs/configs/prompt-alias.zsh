#!/bin/zsh

### alias
alias cpt.clear=_cpt_clear
alias cpt.history-c=_cpt_clean_history
alias cpt.ll=_cpt_list

#alias history-c='clear && history -p'
alias cpt.brew-c=_cpt_brew_reset_update_lock
alias cpt.conda-c='conda clean -t -y && conda clean --packages -y'
# alias cpt.log-erase='du -sm /var/db/diagnostics | awk "{exit !(\$1>1)}" && { sudo log erase --all; du -sh /var/db/diagnostics; printf " 🔔 目录大于1M，是否打开？(Y/y 打开): "; read -r ans; case "$ans" in Y|y) open /var/db/diagnostics;; *) echo " $RIGHT 不打开";; esac; } || du -sh /var/db/diagnostics'

alias cpt.log-erase='{
    LOG="/var/db/diagnostics"
    _print_color "31" ">>> Cleaning $LOG <<<"
    if du -sm $LOG | awk "{exit !(\$1>1)}"; then
        _print_color "35" ">>>>> Before cleaning:"
        du -sh $LOG
        _print_color "35" ">>>>> Cleaning:"
        sudo log erase --all
        _print_color "35" ">>>>> After cleaning:"
        du -sh $LOG
        printf " 🔔 目录大于1M，是否打开？(Y/y 打开): "
        read -r ans
        case "$ans" in
            Y|y) {
                open $LOG
                printf " $E_GREEN_APPLE 打开文件夹进行操作……"
            };;
            *)   echo " ❌ 不打开" ;;
        esac
    else
        du -sh /var/db/diagnostics
    fi
}'

# alias scripts
local _CPT_APACHE_COMPONETS_PATH="/Users/raymondlei/Studios/developments/workspace/thunderboltlei/apache"
alias cpt.git-apache-script='$_CPT_APACHE_COMPONETS_PATH/_git_apache.sh'

local _CPT_SHELL_SCRIPTS_PATH="/Users/raymondlei/Studios/developments/workspace/thunderboltlei/X-Projects/shell"
alias cpt.macos-autoupdate-scrip='zsh $_CPT_SHELL_SCRIPTS_PATH/git/macos_auto_update_script.zsh'
alias cpt.macos-github-repository-synced-toolkit='$_CPT_SHELL_SCRIPTS_PATH/git/macos_github_repository_synced_toolkit.sh'

alias cpt.subl="/Applications/Sublime\ Text.app/Contents/MacOS/sublime_text"