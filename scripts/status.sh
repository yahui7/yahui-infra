#!/bin/bash
# ============================================================
# Yahui 产品矩阵 — 状态检查脚本
# ============================================================

COMPOSE="docker compose"
if ! docker compose version &>/dev/null 2>&1; then
    COMPOSE="docker-compose"
fi

echo "========================================"
echo " Yahui 服务状态"
echo "========================================"
$COMPOSE ps

echo ""
echo "========================================"
echo " 健康检查"
echo "========================================"
for port in 8001 8002 8003 8006 8007 8008; do
    RESULT=$(curl -s "http://localhost:$port/api/health" 2>/dev/null || echo '{"status":"DOWN"}')
    STATUS=$(echo "$RESULT" | grep -o '"status":"[^"]*"' | cut -d'"' -f4)
    printf "  端口 %s : %s\n" "$port" "${STATUS:-DOWN}"
done

echo ""
echo "========================================"
echo " 磁盘使用"
echo "========================================"
docker system df
