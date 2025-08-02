#!/bin/bash

# MCP Turso Cloud Server para Claude Code
cd "$(dirname "$0")"

# Configurar variáveis de ambiente (ajuste com suas credenciais)
export TURSO_API_TOKEN="${TURSO_API_TOKEN:-eyJhbGciOiJFZERTQSIsInR5cCI6IkpXVCJ9...}"
export TURSO_ORGANIZATION="${TURSO_ORGANIZATION:-diegofornalha}"
export TURSO_DEFAULT_DATABASE="${TURSO_DEFAULT_DATABASE:-context-memory}"

# Garantir que o projeto está compilado
if [ ! -d "dist" ] || [ ! -f "dist/index.js" ]; then
    echo "Compilando projeto..." >&2
    npm install >/dev/null 2>&1
    npm run build >/dev/null 2>&1
fi

# Executar o servidor compilado
exec node dist/index.js