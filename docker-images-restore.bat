@echo off
REM Script to restore Docker images from tar files

echo Restoring Docker images from backup...

if not exist "docker-backup" (
    echo Error: docker-backup directory not found!
    pause
    exit /b 1
)

echo [1/6] Restoring Keycloak...
docker load -i docker-backup/keycloak-26.2.3.tar

echo [2/6] Restoring MySQL...
docker load -i docker-backup/mysql-9.2.0.tar

echo [3/6] Restoring Elasticsearch...
docker load -i docker-backup/elasticsearch-8.13.4.tar

echo [4/6] Restoring Kafka...
docker load -i docker-backup/kafka-4.0.0.tar

echo [5/6] Restoring Consul...
docker load -i docker-backup/consul-1.21.0.tar

echo [6/6] Restoring Consul Config Loader...
docker load -i docker-backup/consul-config-loader-v0.4.1.tar

echo.
echo All images restored successfully!
echo You can now run: docker compose -f src/main/docker/services.yml up -d
pause
