#!/bin/bash
# ============================================================
# Yahui 产品矩阵 — 数据库备份脚本
# 用法: ./scripts/backup.sh        # 备份所有数据库
#       crontab -e                 # 添加: 0 3 * * * /path/to/backup.sh
# ============================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP_DIR="$SCRIPT_DIR/../backups/$(date +%Y%m%d_%H%M)"
mkdir -p "$BACKUP_DIR"

APPS=(
    "data-generator:generator.db"
    "data-quality-tool:data_quality.db"
    "aml-assessment:aml.db"
    "report-generator:report_generator.db"
    "ai-data-diagnosis"     # JSON 文件
    "bcm-system:bcm.db"
)

echo "[Backup] 开始备份到 $BACKUP_DIR ..."

for entry in "${APPS[@]}"; do
    app="${entry%%:*}"
    db_file="${entry##*:}"

    CONTAINER="yahui-$(echo $app | tr '_' '-')"
    # 简化容器名映射
    case $app in
        data-generator)     CONTAINER="yahui-generator" ;;
        data-quality-tool)  CONTAINER="yahui-quality" ;;
        aml-assessment)     CONTAINER="yahui-aml" ;;
        report-generator)   CONTAINER="yahui-report" ;;
        ai-data-diagnosis)  CONTAINER="yahui-diagnosis" ;;
        bcm-system)         CONTAINER="yahui-bcm" ;;
    esac

    if docker ps --format '{{.Names}}' | grep -q "^${CONTAINER}$"; then
        if [ "$app" = "ai-data-diagnosis" ]; then
            # 此应用存储为 JSON 文件
            docker cp "$CONTAINER:/app/data" "$BACKUP_DIR/$app" 2>/dev/null || echo "  [SKIP] $app 数据目录为空"
        else
            docker cp "$CONTAINER:/app/data/$db_file" "$BACKUP_DIR/$db_file" 2>/dev/null || echo "  [SKIP] $app 数据库不存在"
        fi
        echo "  [OK] $app"
    else
        echo "  [SKIP] $app 容器未运行"
    fi
done

# 保留最近 7 个备份
find "$SCRIPT_DIR/../backups" -maxdepth 1 -type d -mtime +7 -exec rm -rf {} \; 2>/dev/null || true

echo "[Backup] 完成！$(ls "$BACKUP_DIR" | wc -l) 个文件已备份"
