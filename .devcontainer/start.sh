#!/bin/bash
cd "$(dirname "$0")/.."
export N8N_PORT=5678 GENERIC_TIMEZONE=America/Santiago
if [ -n "$CODESPACE_NAME" ]; then
  export N8N_EDITOR_BASE_URL="https://${CODESPACE_NAME}-5678.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}/"
  export WEBHOOK_URL="$N8N_EDITOR_BASE_URL" N8N_PROXY_HOPS=1 N8N_PUSH_BACKEND=sse
fi
pgrep -x ollama >/dev/null || (nohup ollama serve >/tmp/ollama.log 2>&1 &)
until curl -s http://127.0.0.1:11434/api/version >/dev/null; do sleep 2; done
ollama pull qwen2.5:7b && ollama pull nomic-embed-text
if [ ! -f "$HOME/.importado" ]; then
  n8n import:credentials --input=credencial-ollama.json && n8n import:workflow --input=workflow-agente-rag.json && touch "$HOME/.importado"
fi
n8n start
