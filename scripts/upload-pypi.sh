#!/bin/bash
set -euo pipefail

VENV_PATH=".venv/bin/activate"

# 颜色输出
info()  { echo -e "\033[1;34m[INFO]\033[0m $*"; }
warn()  { echo -e "\033[1;33m[WARN]\033[0m $*"; }
error() { echo -e "\033[1;31m[ERROR]\033[0m $*"; }

load_env() {
    if [[ -f "$VENV_PATH" ]]; then
        source "$VENV_PATH"
        info "虚拟环境已激活"
    else
        error "找不到虚拟环境 $VENV_PATH"
        exit 1
    fi
}

check_module() {
    local module="$1"
    python -c "import $module" 2>/dev/null || {
        error "缺少 Python 模块: $module"
        warn  "安装方式: pip install $module"
        exit 1
    }
}

check_tools() {
    check_module build
    check_module twine
}

build_pkg() {
    info "清理旧的 dist/ 目录..."
    rm -rf dist/
    info "开始构建包..."
    python -m build
}

upload_pkg() {
    warn "即将上传到 PyPI（生产环境）"
    read -p "确认上传? (y/N): " confirm
    if [[ "$confirm" =~ ^[Yy]$ ]]; then
        python -m twine upload dist/*
        info "上传完成 ✅"
    else
        warn "已取消上传"
    fi
}

main() {
    load_env
    check_tools
    build_pkg
    upload_pkg
}

main "$@"
