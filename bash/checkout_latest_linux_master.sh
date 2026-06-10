#!/usr/bin/env bash
#
# 用法:
#   ./checkout_linux_master.sh <linux仓库路径>
#
# 示例:
#   ./checkout_linux_master.sh ./linux
#   ./checkout_linux_master.sh /home/user/linux
#
# 说明:
#   该脚本会在指定的 Linux 内核源码仓库中执行:
#     git fetch origin
#     git checkout master
#     git reset --hard origin/master
#
# 注意:
#   git reset --hard 会丢弃本地已跟踪文件的未提交修改。

set -euo pipefail

usage() {
    echo "用法: $0 <linux仓库路径>"
    echo
    echo "示例:"
    echo "  $0 ./linux"
    echo "  $0 /home/user/linux"
}

if [[ $# -ne 1 ]]; then
    usage
    exit 1
fi

if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    usage
    exit 0
fi

repo_path="$1"

if [[ ! -d "$repo_path" ]]; then
    echo "错误: 路径不存在或不是目录: $repo_path" >&2
    exit 1
fi

if ! git -C "$repo_path" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "错误: 目标路径不是 Git 仓库: $repo_path" >&2
    exit 1
fi

echo "进入仓库: $repo_path"

echo "获取 origin 最新代码..."
git -C "$repo_path" fetch origin

echo "切换到 master 分支..."
git -C "$repo_path" checkout master

echo "重置到 origin/master..."
git -C "$repo_path" reset --hard origin/master

echo "完成。当前最新提交:"
git -C "$repo_path" log --oneline -1
