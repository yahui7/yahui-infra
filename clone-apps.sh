#!/bin/bash
# ============================================================
# 一键克隆所有应用仓库到上级目录
# ============================================================
set -e

GITHUB_BASE="git@github.com:yahui7"
PARENT="$(dirname "$(pwd)")"

APPS=(
    "data-generator"
    "data-quality-tool"
    "aml-assessment"
    "report-generator"
    "ai-data-diagnosis"
    "bcm-system"
    "financial-data-portfolio"
)

echo "========================================"
echo " 克隆 Yahui 产品矩阵所有仓库"
echo " 目标目录: $PARENT"
echo "========================================"

cd "$PARENT"

for app in "${APPS[@]}"; do
    if [ -d "$app/.git" ]; then
        echo "[SKIP] $app 已存在，执行 git pull..."
        (cd "$app" && git pull --ff-only) || echo "  [!] pull 失败，跳过"
    else
        echo "[CLONE] $app ..."
        git clone "$GITHUB_BASE/$app.git" || echo "  [!] 仓库 $app 不存在或未创建，跳过"
    fi
done

echo ""
echo "========================================"
echo " 全部完成！"
echo " 运行部署: cd yahui-infra && ./scripts/deploy.sh"
echo "========================================"
