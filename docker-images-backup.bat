@echo off
REM Script to backup Docker images to tar files

echo Creating docker-backup directory...
if not exist "docker-backup" mkdir docker-backup

echo Backing up Docker images...

echo [1/6] Backing up Keycloak...
docker save -o docker-backup/keycloak-26.2.3.tar quay.io/keycloak/keycloak:26.2.3

echo [2/6] Backing up MySQL...
docker save -o docker-backup/mysql-9.2.0.tar mysql:9.2.0

echo [3/6] Backing up Elasticsearch...
docker save -o docker-backup/elasticsearch-8.13.4.tar docker.elastic.co/elasticsearch/elasticsearch:8.13.4

echo [4/6] Backing up Kafka...
docker save -o docker-backup/kafka-4.0.0.tar apache/kafka-native:4.0.0

echo [5/6] Backing up Consul...
docker save -o docker-backup/consul-1.21.0.tar bitnami/consul:1.21.0

echo [6/6] Backing up Consul Config Loader...
docker save -o docker-backup/consul-config-loader-v0.4.1.tar jhipster/consul-config-loader:v0.4.1

echo.
echo Backup completed! Files saved to docker-backup directory.
echo Total size: approximately 3GB
echo.
echo To restore these images, run: docker-images-restore.bat
pause
