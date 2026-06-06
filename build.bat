@echo off
echo ========================================
echo   ZhiYuan One-Click Build
echo ========================================
echo.
echo [1/2] Pulling base image (RAGFlow backend + AI models^)...
docker pull infiniflow/ragflow:v0.20.1-slim
if %errorlevel% neq 0 (
    echo ERROR: Cannot pull base image. Check network or Docker Hub access.
    pause
    exit /b 1
)
echo.
echo [2/2] Building ZhiYuan...
docker build -f Dockerfile.custom -t zhiyuan:v1.0 .
echo.
echo Done! To start ZhiYuan:
echo   cd docker ^&^& docker compose up -d
echo   Open http://localhost
pause
