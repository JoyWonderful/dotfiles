#!/usr/bin/bash
# 分支与状态
# 参见 https://git-scm.com/docs/git-status/zh_HANS-CN
DIV="\e[0m \e[2m\ue0b1\e[0m " # 变量透传不了
widget_git_status() {
    # 不在 Git 仓库中则静默退出
    local branch
    branch=$(git symbolic-ref --short HEAD 2>/dev/null) || \
    branch=$(git rev-parse --short HEAD 2>/dev/null) || return 0

    local symbols=""

    # 检查工作区/暂存区状态
    local status_output
    status_output=$(git status --porcelain 2>/dev/null)

    if [[ -n "$status_output" ]]; then
        # 有未暂存修改
        if echo "$status_output" | grep -q '^.[MD]'; then
            symbols+=$'\Uf11e8 ' # '󱇨'
        fi
        # 有已暂存修改
        if echo "$status_output" | grep -q '^[MADRC]'; then
            symbols+=$'\Uf0752 ' # '󰝒'
        fi
        # 有未跟踪文件
        if echo "$status_output" | grep -q '^??'; then
            symbols+=$'\Uf1036 ' # '󱀶'
        fi
    fi

    # 检查上游差异
    local upstream
    upstream=$(git rev-parse --abbrev-ref --symbolic-full-name @{u} 2>/dev/null)
    if [[ -n "$upstream" ]]; then
        local ahead behind
        ahead=$(git rev-list --count @{u}..HEAD 2>/dev/null)
        behind=$(git rev-list --count HEAD..@{u} 2>/dev/null)
        [[ "$ahead" -gt 0 ]] 2>/dev/null && symbols+=$'\Uf005d ' # '󰁝'
        [[ "$behind" -gt 0 ]] 2>/dev/null && symbols+=$'\Uf0045 ' # '󰁅'
    fi

    # 输出：分支名 + 状态符号
    symbols=$(echo $symbols | sed 's/[\t ]\+$//') # 去掉末尾空格
    echo -e "\Uf062c $branch" # '󰘬'
    [[ -n "$symbols" ]] && echo -e " $symbols"
    echo -e "$DIV"
}

widget_git_status
true
