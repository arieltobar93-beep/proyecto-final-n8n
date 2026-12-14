#!/bin/bash
export N8N_PORT=5678
export GENERIC_TIMEZONE=America/Santiago
if [ -n "$CODESPACE_NAME" ]; then
  export N8N_EDITOR_BASE_URL="https://${CODESPACE_NAME}-5678.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}/"
  export WEBHOOK_URL="$N8N_EDITOR_BASE_URL"
  export N8N_PROXY_HOPS=1
  export N8N_PUSH_BACKEND=sse
fi
n8n start
