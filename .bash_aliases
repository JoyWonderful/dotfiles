#! /usr/bin/bash
# 这里有 alias 和类似于 alias 的函数

###################
# System defaults #
###################

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
    
    alias diff='diff --color=auto'
fi

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

################
# My utilities #
################
alias version="uname -a; echo; cat /etc/os-release"
alias pause="read -s -n 1 -p $'\033[s\033[2mPress any key to continue...\033[0m'; echo -ne '\033[u\033[2K'"
alias dotfiles='git --git-dir="$HOME/MyCode/MyGit/dotfiles.git" --work-tree="$HOME"'
alias update-grub='sudo grub-mkconfig -o /boot/grub/grub.cfg'
alias pacman-autoremove='sudo pacman -Qtdq | sudo pacman -Rns -' # Q=>d:deps; t:unrequired;; R=>n:nosave(remove configs);s:recursively(remove unused deps)
function pacman-pkglist-diff() { # 比较 pkglist.txt 记录的与实际安装的是否相符
    local PACMAN_LIST=$(mktemp pacman-generated-list-XXXXXX -p /tmp --suffix=.txt)
    local PKG_LIST=$(mktemp pkg-list-XXXXXX -p /tmp --suffix=.txt)
    pacman -Qqen > $PACMAN_LIST
    sed -e 's/#.*//' -e 's/[[:space:]]*$//' -e '/^[[:space:]]*$/d' pkglist.txt | sort > $PKG_LIST
    if [ -f /usr/bin/git ]; then
        git diff --no-index $PACMAN_LIST $PKG_LIST
    else
        diff -u --color $PACMAN_LIST $PKG_LIST
    fi
    rm $PKG_LIST $PACMAN_LIST
}
