@echo off
cd /d "%~dp0docker"
echo Stopping ZhiYuan...
docker compose -f docker-compose.yml down
echo Done.
pause
