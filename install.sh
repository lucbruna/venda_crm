#!/bin/bash
# =============================================================================
# Evo CRM Community - Script de Instalação (Ubuntu/Debian)
# =============================================================================
# Uso: chmod +x install.sh && sudo ./install.sh
# =============================================================================

set -e

echo "========================================"
echo "  Evo CRM Community - Instalação"
echo "========================================"

# Verificar se está rodando como root
if [ "$EUID" -ne 0 ]; then
  echo "Execute como root: sudo ./install.sh"
  exit 1
fi

# Configurar timezone
echo "[1/7] Configurando timezone..."
timedatectl set-timezone America/Sao_Paulo

# Atualizar sistema
echo "[2/7] Atualizando sistema..."
apt update
apt upgrade -y

# Instalar dependências
echo "[3/7] Instalando dependências..."
apt-get install -y apparmor-utils curl

# Instalar Docker
echo "[4/7] Instalando Docker..."
curl -fsSL https://get.docker.com | bash

# Inicializar Docker Swarm
echo "[5/7] Inicializando Docker Swarm..."
docker swarm init 2>/dev/null || echo "Swarm já inicializado"

# Criar rede overlay
echo "[6/7] Criando rede overlay..."
docker network create --driver=overlay --attachable minha_rede 2>/dev/null || echo "Rede já existe"

# Criar volumes externos
echo "[7/7] Criando volumes externos..."
docker volume create volume_swarm_shared 2>/dev/null || true
docker volume create volume_swarm_certificates 2>/dev/null || true
docker volume create portainer_data 2>/dev/null || true
docker volume create postgres_data 2>/dev/null || true
docker volume create redis_data 2>/dev/null || true
docker volume create evolution_go_data 2>/dev/null || true
docker volume create evolution_go_logs 2>/dev/null || true

echo "========================================"
echo "  Instalação concluída!"
echo "========================================"
echo ""
echo "Para fazer o deploy dos stacks, execute:"
echo ""
echo "  docker stack deploy -c '1 - traefik.yaml' traefik"
echo "  docker stack deploy -c '2 - portainer.yaml' portainer"
echo "  docker stack deploy -c '3 - postgres.yaml' postgres"
echo "  docker stack deploy -c '4 - redis.yaml' redis"
echo "  docker stack deploy -c '5 - evogo.yaml' evogo"
echo "  docker stack deploy -c '6 - evocrm.yaml' evocrm"
echo ""
echo "Ou deploy tudo de uma vez:"
echo ""
echo "  for f in *.yaml; do"
echo "    name=\$(basename \"\$f\" .yaml | sed 's/^[0-9]* - //')"
echo "    docker stack deploy -c \"\$f\" \"\$name\""
echo "  done"
echo ""
