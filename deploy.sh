#!/bin/bash

# --- Script de Despliegue Automatizado ---
echo "================================================="
echo "Iniciando Despliegue Automatizado de Infraestructura"
echo "================================================="

# 1. Definir variables
REPO_DIR="$HOME/proyecto-integrador"
URL_COMPOSE="https://raw.githubusercontent.com/Juval-MD/proyecto-integrador-infra/main/docker-compose.yml"
URL_PROM="https://raw.githubusercontent.com/Juval-MD/proyecto-integrador-infra/main/prometheus.yml"

# 2. Asegurar que el directorio existe
mkdir -p $REPO_DIR
cd $REPO_DIR

echo "[+] Descargando archivos de configuración actualizados desde GitHub..."
# 3. Descargar las versiones más recientes desde el repositorio
wget -q -O docker-compose.yml $URL_COMPOSE
wget -q -O prometheus.yml $URL_PROM

echo "[+] Verificando e instalando dependencias del sistema..."
# 4. Asegurar que Docker y el plugin de Compose estén instalados
if ! command -v docker &> /dev/null; then
    apt-get update && apt-get install docker.io -y
fi

echo "[+] Levantando microservicios y entorno de monitoreo..."
# 5. Ejecutar la orquestación de contenedores
docker compose up -d

echo "================================================="
echo "Despliegue completado con éxito."
echo "WordPress: http://localhost:8080"
echo "Grafana Dashboard: http://localhost:3000 (Credenciales: admin/admin)"
echo "================================================="
