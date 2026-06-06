@echo off
cd /d "%~dp0docker"
echo Starting ZhiYuan...
docker compose -f docker-compose.yml up -d
echo.
echo ZhiYuan started. Visit:
echo   http://localhost        (frontend)
echo   http://localhost:9380   (API)
echo.
echo To stop: docker compose -f docker-compose.yml down
pause
