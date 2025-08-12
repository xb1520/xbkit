#!/bin/bash

set -e  # 出错立即退出

current_branch=$(git symbolic-ref --short HEAD)

echo "[INFO] 当前分支: $current_branch"

echo "[INFO] 推送到 origin/$current_branch"
git push origin "$current_branch"

echo "[INFO] 推送到 github/$current_branch"
git push github "$current_branch"

echo "[INFO] 推送完成"
