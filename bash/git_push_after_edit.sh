#!/usr/bin/env bash

# ============================================================
# 脚本名称：git_push_after_edit.sh
#
# 功能：
#   适用于“已经修改完代码”的情况。
#   脚本会先把当前本地修改提交到本地仓库；
#   然后执行 git pull --rebase，把远程最新提交接到本地提交之前；
#   最后执行 git push，把本地提交推送到 GitHub。
#
# 执行流程：
#   git add .
#   git commit -m "提交信息"
#   git pull --rebase
#   git push
#
# 使用前注意：
#   需要先 cd 到目标代码路径，也就是 Git 仓库根目录。
#
#   例如：
#     cd /mnt/data/bks/LSJ/LGS/workstation_2/LifeGuard
#
# 示例用法：
#   ./git_push_after_edit.sh
#
#   或者自定义 commit message：
#   ./git_push_after_edit.sh "Fix bug in LifeGuard"
#
# 注意：
#   如果 git pull --rebase 过程中出现冲突，需要你手动解决冲突。
#   解决冲突后执行：
#     git add .
#     git rebase --continue
#     git push
# ============================================================

set -e

COMMIT_MSG="${1:-Update code}"

echo "Step 1: 查看当前 Git 状态..."
git status

echo "Step 2: 添加所有修改到暂存区..."
git add .

if git diff --cached --quiet; then
  echo "没有检测到需要提交的修改，跳过 commit。"
else
  echo "Step 3: 提交本地修改..."
  git commit -m "$COMMIT_MSG"
fi

echo "Step 4: 使用 rebase 同步远程仓库最新代码..."
git pull --rebase

echo "Step 5: 推送到远程仓库..."
git push

echo "完成：代码已经推送到 GitHub。"
