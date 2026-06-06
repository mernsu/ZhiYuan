#!/bin/bash
# =============================================
#  ZhiYuan One-Click Build
#  产物: zhiyuan:v1.0 Docker 镜像
#  用法: bash build.sh
# =============================================
set -e

echo "========================================"
echo "  ZhiYuan Builder"
echo "========================================"

# 1. 拉取基础镜像
echo "[1/2] Pulling base image (RAGFlow backend + AI models)..."
docker pull infiniflow/ragflow:v0.20.1-slim

# 2. 构建（前端 dist 已包含在发行包中）
echo "[2/2] Building ZhiYuan..."
docker build -f Dockerfile.custom -t zhiyuan:v1.0 .

echo ""
echo "Done! To start ZhiYuan:"
echo "  cd docker && docker compose up -d"
echo "  Open http://localhost"
