#!/bin/bash
# =============================================
#  Atlas Toldos — Setup automático do VPS
#  Execute: chmod +x setup.sh && ./setup.sh
# =============================================

set -e  # Para o script se qualquer comando falhar

echo ""
echo "========================================"
echo "  Atlas Toldos — Setup do Servidor"
echo "========================================"
echo ""

# --- 1. Verificar se está rodando como root ---
if [ "$EUID" -ne 0 ]; then
  echo "❌ Execute como root: sudo ./setup.sh"
  exit 1
fi

# --- 2. Atualizar o sistema ---
echo "📦 Atualizando o sistema..."
apt update && apt upgrade -y

# --- 3. Instalar Docker ---
echo ""
echo "🐳 Instalando Docker..."
apt install -y docker.io docker-compose curl git

systemctl enable docker
systemctl start docker

echo "✅ Docker instalado: $(docker --version)"

# --- 4. Carregar variáveis do .env ---
if [ ! -f ".env" ]; then
  echo ""
  echo "⚠️  Arquivo .env não encontrado!"
  echo "   Copie o .env.example e preencha:"
  echo "   cp .env.example .env && nano .env"
  exit 1
fi

export $(grep -v '^#' .env | xargs)

# --- 5. Subir a Evolution API ---
echo ""
echo "🚀 Subindo a Evolution API..."
docker-compose up -d

# --- 6. Aguardar a API inicializar ---
echo ""
echo "⏳ Aguardando a Evolution API inicializar (15 segundos)..."
sleep 15

# --- 7. Verificar se está rodando ---
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:${EVOLUTION_PORT:-8080} 2>/dev/null || echo "000")

if [ "$HTTP_STATUS" == "200" ] || [ "$HTTP_STATUS" == "404" ]; then
  echo ""
  echo "✅ Evolution API está rodando!"
  echo ""
  echo "========================================"
  echo "  ✅ SETUP CONCLUÍDO COM SUCESSO!"
  echo "========================================"
  echo ""
  echo "  Acesse o painel em:"
  echo "  http://${VPS_IP:-SEU.IP.AQUI}:${EVOLUTION_PORT:-8080}/manager"
  echo ""
  echo "  Próximo passo: execute ./scripts/connect-whatsapp.sh"
  echo "========================================"
else
  echo ""
  echo "⚠️  Algo pode ter dado errado. Verifique os logs:"
  echo "   docker logs evolution_api --tail 30"
fi
