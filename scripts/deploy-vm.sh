#!/bin/bash
# ============================================================
# Yahui 产品矩阵 — VM 一键部署脚本
# ============================================================
set -e

echo "========================================"
echo " Yahui 金融数据产品矩阵 — Docker 部署"
echo "========================================"

# 检查 Docker
if ! command -v docker &>/dev/null; then
    echo "[ERROR] 请先安装 Docker: https://docs.docker.com/engine/install/"
    exit 1
fi

if ! docker compose version &>/dev/null 2>&1 && ! docker-compose version &>/dev/null 2>&1; then
    echo "[ERROR] 请安装 Docker Compose"
    exit 1
fi

COMPOSE="docker compose"
if ! docker compose version &>/dev/null 2>&1; then
    COMPOSE="docker-compose"
fi

echo ""
echo "[1/3] 停止旧容器..."
$COMPOSE down 2>/dev/null || true

echo "[2/3] 构建并启动所有服务..."
$COMPOSE up -d --build

echo "[3/3] 等待服务就绪..."
sleep 5

echo ""
echo "========================================"
echo " 部署完成！访问地址："
echo "========================================"
echo "  数据生成器:       http://$(hostname -I 2>/dev/null || echo 'localhost'):8001"
echo "  数据质量检测:     http://$(hostname -I 2>/dev/null || echo 'localhost'):8002"
echo "  洗钱风险评估:     http://$(hostname -I 2>/dev/null || echo 'localhost'):8003"
echo "  报告生成器:       http://$(hostname -I 2>/dev/null || echo 'localhost'):8006"
echo "  AI就绪度诊断:     http://$(hostname -I 2>/dev/null || echo 'localhost'):8007"
echo "  BCM管理系统:       http://$(hostname -I 2>/dev/null || echo 'localhost'):8008"
echo ""
echo " 健康检查:"
for port in 8001 8002 8003 8006 8007 8008; do
    STATUS=$(curl -s -o /dev/null -w "%{http_code}" "http://localhost:$port/api/health" 2>/dev/null || echo "FAIL")
    echo "  端口 $port: $STATUS"
done
