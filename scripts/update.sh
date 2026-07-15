#!/bin/bash
# ============================================================
# Yahui 产品矩阵 — 更新脚本
# 用法: ./scripts/update.sh [app-name|all]
# 示例: ./scripts/update.sh aml-assessment
#       ./scripts/update.sh all
# ============================================================
set -e

COMPOSE="docker compose"
if ! docker compose version &>/dev/null 2>&1; then
    COMPOSE="docker-compose"
fi

update_app() {
    local app=$1
    echo "[Updating] $app..."

    cd "$(dirname "$0")/../$app"

    # 拉取最新代码
    if [ -d .git ]; then
        git pull --ff-only
    fi

    cd "$(dirname "$0")/.."

    # 重建容器
    $COMPOSE up -d --build "$app"

    echo "[OK] $app 更新完成"
}

case "${1:-all}" in
    all)
        for app in data-generator data-quality-tool aml-assessment report-generator ai-data-diagnosis bcm-system; do
            update_app "$app"
        done
        # 如果 nginx 配置变了也重建
        $COMPOSE up -d --build nginx 2>/dev/null || true
        ;;
    *)
        update_app "$1"
        ;;
esac

echo ""
echo "服务状态:"
$COMPOSE ps
