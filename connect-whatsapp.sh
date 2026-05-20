#!/bin/bash
# =============================================
#  Atlas Toldos — Conectar WhatsApp
#  Cria a instância e exibe o QR Code
# =============================================

set -e

# Carregar variáveis
if [ ! -f ".env" ]; then
  echo "❌ Arquivo .env não encontrado. Rode o setup.sh primeiro."
  exit 1
fi
export $(grep -v '^#' .env | xargs)

API_URL="http://localhost:${EVOLUTION_PORT:-8080}"
INSTANCE="${WHATSAPP_INSTANCE_NAME:-atlas-toldos}"
API_KEY="${AUTHENTICATION_API_KEY}"

echo ""
echo "========================================"
echo "  Conectando WhatsApp — Atlas Toldos"
echo "========================================"
echo ""

# --- Criar a instância ---
echo "📱 Criando instância '$INSTANCE'..."
RESPONSE=$(curl -s -X POST "$API_URL/instance/create" \
  -H "apikey: $API_KEY" \
  -H "Content-Type: application/json" \
  -d "{
    \"instanceName\": \"$INSTANCE\",
    \"integration\": \"WHATSAPP-BAILEYS\"
  }")

echo "$RESPONSE" | python3 -c "
import sys, json
d = json.load(sys.stdin)
if d.get('instance'):
    print('✅ Instância criada com sucesso!')
else:
    print('ℹ️  Resposta:', json.dumps(d, indent=2))
" 2>/dev/null || echo "Resposta: $RESPONSE"

# --- Gerar QR Code ---
echo ""
echo "📲 Gerando QR Code..."
sleep 2

QR_RESPONSE=$(curl -s "$API_URL/instance/connect/$INSTANCE" \
  -H "apikey: $API_KEY")

echo ""
echo "========================================"
echo "  ESCANEIE O QR CODE NO WHATSAPP:"
echo "========================================"
echo ""
echo "$QR_RESPONSE" | python3 -c "
import sys, json
try:
    d = json.load(sys.stdin)
    qr = d.get('qrcode', {}).get('base64') or d.get('base64') or ''
    if qr:
        print('QR Code gerado! Acesse o painel para escanear:')
        print()
    code = d.get('qrcode', {}).get('code') or d.get('code') or ''
    if code:
        print('Código:', code[:60], '...')
    print()
    print('Ou acesse diretamente no navegador:')
except:
    print(sys.stdin.read())
" 2>/dev/null

echo "  http://${VPS_IP:-SEU.IP.AQUI}:${EVOLUTION_PORT:-8080}/manager"
echo ""
echo "No painel: clique na instância '$INSTANCE' → botão 'Connect'"
echo ""
echo "========================================"
echo "  No WhatsApp Business do celular:"
echo "  ⋮ → Aparelhos conectados → Conectar"
echo "========================================"
