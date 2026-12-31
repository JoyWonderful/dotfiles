#!/usr/bin/bash
DIV="\e[0m \e[2m\ue0b1\e[0m " # 变量透传不了
widget_node_package() {
    # 获取不了，要么是没有 npm，要么不是 node 项目，即退出
    local name version
    name=$(npm pkg get name 2>/dev/null) || return 0
    version=$(npm pkg get version 2>/dev/null) || return 0
    echo -e "\Uf03d7 ${name}@${version}$DIV" # '󰏗'
}
widget_node_package

