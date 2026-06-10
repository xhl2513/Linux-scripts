#!/usr/bin/env bash

# ============================================================
# 脚本名称：git_push_before_edit.sh
#
# 功能：
#   适用于“还没开始修改代码”的情况。
#   脚本会先执行 git pull --rebase，把 GitHub 上的最新代码同步到本地；
#   然后暂停，等待你手动修改代码；
#   修改完成后按 Enter，脚本会自动执行：
#     git add .
#     git commit -m "提交信息"
#     git push
#
# 使用前注意：
#   需要先 cd 到目标代码路径，也就是 Git 仓库根目录。
#
#   例如：
#     cd /mnt/data/bks/LSJ/LGS/workstation_2/LifeGuard
#
# 示例用法：
#   ./git_push_before_edit.sh
#
#   或者自定义 commit message：
#   ./git_push_before_edit.sh "Update LifeGuard code"
#
# 注意：
#   如果 git pull --rebase 过程中出现冲突，需要你手动解决冲突。
# ============================================================

set -e

COMMIT_MSG="${1:-Update code}"

echo "Step 1: 同步远程仓库最新代码..."
git pull --rebase

echo
echo "现在你可以开始修改代码。"
echo "修改完成后，回到这个终端并按 Enter 继续提交和推送..."
read -r

echo "Step 2: 查看当前 Git 状态..."
git status

echo "Step 3: 添加所有修改到暂存区..."
git add .

if git diff --cached --quiet; then
  echo "没有检测到需要提交的修改。"
  exit 0
fi

echo "Step 4: 提交本地修改..."
git commit -m "$COMMIT_MSG"

echo "Step 5: 推送到远程仓库..."
git push

echo "完成：代码已经推送到 GitHub。"
