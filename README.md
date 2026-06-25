# Evo CRM Community

Stack completo do **Evo CRM Community** com integração WhatsApp (Evolution API), inteligência artificial e chatbot.

## Arquitetura

| Serviço | Descrição | Porta |
|---------|-----------|-------|
| `traefik` | Proxy reverso com SSL Let's Encrypt | 80, 443 |
| `portainer` | Gerenciamento Docker | 9000 |
| `postgres` | Banco de dados (pgvector) | 5432 |
| `redis` | Cache e filas | 6379 |
| `evolution_go` | API WhatsApp | 4000 |
| `evo_gateway` | Gateway Nginx | 3030 |
| `evo_auth` | Autenticação (Rails) | 3001 |
| `evo_auth_sidekiq` | Jobs de autenticação | - |
| `evo_crm` | CRM principal (Rails) | 3000 |
| `evo_crm_sidekiq` | Jobs do CRM | - |
| `evo_core` | Core de IA (Go) | 5555 |
| `evo_processor` | Processador de IA (Python) | 8000 |
| `evo_bot_runtime` | Runtime de chatbot | 8080 |
| `evo_frontend` | Frontend React | 80 |

## Pré-requisitos

- Docker Desktop (Windows/Mac) ou Docker Engine (Linux)
- Docker Compose V2
- Git

## Como Rodar Localmente

1. Clone o repositório:

```bash
git clone <seu-repo-url>
cd venda_crm
```

2. (Opcional) Edite o arquivo `.env` com suas configurações:

```bash
notepad .env
```

3. Inicie todos os serviços:

```bash
docker compose up -d
```

4. Acompanhe os logs:

```bash
docker compose logs -f
```

5. Acesse:

- **Frontend:** http://localhost
- **Gateway API:** http://localhost:3030
- **Auth API:** http://localhost:3001
- **CRM API:** http://localhost:3000
- **Evolution API:** http://localhost:4000
- **Portainer:** http://localhost:9000

## Comandos Úteis

```bash
# Parar todos os serviços
docker compose down

# Parar e remover volumes
docker compose down -v

# Reiniciar um serviço específico
docker compose restart evo_crm

# Ver logs de um serviço
docker compose logs -f evo_crm

# Executar comando em um container
docker compose exec evo_crm bash
```

## Deploy em Produção (Docker Swarm)

Para ambiente de produção com Docker Swarm, utilize os arquivos `*.yaml` individuais:

```bash
# Inicializar Swarm
docker swarm init

# Criar rede
docker network create --driver=overlay minha_rede

# Volumes externos (ajuste conforme necessário)
docker volume create volume_swarm_shared
docker volume create volume_swarm_certificates
docker volume create portainer_data
docker volume create postgres_data
docker volume create redis_data
docker volume create evolution_go_data
docker volume create evolution_go_logs

# Deploy dos stacks
docker stack deploy -c "1 - traefik.yaml" traefik
docker stack deploy -c "2 - portainer.yaml" portainer
docker stack deploy -c "3 - postgres.yaml" postgres
docker stack deploy -c "4 - redis.yaml" redis
docker stack deploy -c "5 - evogo.yaml" evogo
docker stack deploy -c "6 - evocrm.yaml" evocrm
```

Ou use o script `install.sh` para instalação automatizada em servidor Linux.

## Estrutura do Projeto

```
venda_crm/
├── 1 - traefik.yaml       # Stack Traefik (Swarm)
├── 2 - portainer.yaml     # Stack Portainer (Swarm)
├── 3 - postgres.yaml      # Stack PostgreSQL (Swarm)
├── 4 - redis.yaml         # Stack Redis (Swarm)
├── 5 - evogo.yaml         # Stack Evolution API (Swarm)
├── 6 - evocrm.yaml        # Stack Evo CRM (Swarm)
├── docker-compose.yml     # Ambiente local (Docker Compose)
├── .env                   # Variáveis de ambiente
├── install.sh             # Script de instalação (Linux)
└── README.md              # Este arquivo
```
