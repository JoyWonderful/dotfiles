#!/usr/bin/bash
DIV="\e[0m \e[2m\ue0b1\e[0m " # 变量透传不了
widget_python_venv() {
    [ -z "$VIRTUAL_ENV" ] && return 0 # 未启用，静默退出
    local venv_dir=$(basename $VIRTUAL_ENV)
    echo -e "\Uf0320 $venv_dir$DIV"
}
widget_python_venv
