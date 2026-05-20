# 🏠 Atlas Toldos — Bot WhatsApp

Bot de atendimento automático para WhatsApp usando **Evolution API** + **Typebot** + **VPS**.

## 📊 Resumo

| Item | Detalhe |
|------|---------|
| **Custo mensal** | ~R$ 37/mês (só o VPS) |
| **Dificuldade** | Média |
| **Tempo de setup** | 4 a 8 horas |

## ⚙️ Como funciona

```
Cliente manda mensagem
    → Evolution API recebe
    → Typebot processa
    → Bot responde automaticamente
    → Se necessário, transfere para a atendente
```

## 📁 Estrutura do projeto

```
atlas-toldos-bot/
├── README.md                         ← Você está aqui
├── .env.example                      ← Variáveis de ambiente (copie para .env)
├── docker-compose.yml                ← Sobe a Evolution API com um comando
├── scripts/
│   ├── setup.sh                      ← Instala tudo no VPS automaticamente
│   └── connect-whatsapp.sh           ← Gera o QR Code para conectar
├── evolution-api/
│   └── instance-config.json          ← Config da instância "atlas-toldos"
├── typebot-flows/
│   ├── principal.json                ← Fluxo principal (menu com 5 opções)
│   └── fora-horario.json             ← Fluxo de mensagem fora do horário
└── docs/
    └── roteiro-completo.md           ← Guia passo a passo completo
```

## 🚀 Como usar

### 1. Clone o repositório
```bash
git clone https://github.com/SEU_USUARIO/atlas-toldos-bot.git
cd atlas-toldos-bot
```

### 2. Configure as variáveis de ambiente
```bash
cp .env.example .env
# Edite o arquivo .env com seus dados
nano .env
```

### 3. Contrate o VPS e faça o deploy
```bash
# Conecte no seu VPS via SSH
ssh root@SEU.IP.AQUI

# Clone o repositório no servidor
git clone https://github.com/SEU_USUARIO/atlas-toldos-bot.git
cd atlas-toldos-bot

# Execute o script de setup
chmod +x scripts/setup.sh
./scripts/setup.sh
```

### 4. Conecte o WhatsApp
```bash
./scripts/connect-whatsapp.sh
# Escaneie o QR Code que aparecerá no terminal
```

## 💰 Custos mensais

| Item | Custo |
|------|-------|
| Typebot | R$ 0 (plano gratuito) |
| Evolution API | R$ 0 (open source) |
| VPS Hostinger KVM1 | ~R$ 37/mês |
| **TOTAL** | **~R$ 37/mês** |

## 🔗 Links úteis

- [Typebot](https://typebot.io) — Editor visual dos fluxos
- [Evolution API (docs)](https://doc.evolution-api.com) — Documentação em português
- [Hostinger VPS](https://hostinger.com.br/vps-hosting) — Contratar o servidor
- [PuTTY (Windows)](https://putty.org) — Acessar servidor via terminal

## 📋 Checklist de implementação

- [ ] Conta no Typebot criada
- [ ] Bot principal criado e publicado
- [ ] Bot fora do horário criado
- [ ] IDs dos bots anotados
- [ ] VPS contratado na Hostinger (Ubuntu 22.04, KVM 1)
- [ ] Docker instalado no servidor
- [ ] Evolution API rodando (`http://IP:8080` responde `online`)
- [ ] Instância "atlas-toldos" criada no painel
- [ ] QR Code escaneado (status: CONNECTED)
- [ ] Integração Typebot ativada
- [ ] Notificação para atendente testada
- [ ] Teste completo com outro celular

---
*Gerado por Claude (Anthropic) — 2026*
