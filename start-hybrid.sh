#!/bin/bash

# MCP Turso Híbrido - Funciona com local e cloud
cd "$(dirname "$0")"

# Configurar modo (local por padrão)
export TURSO_MODE="${TURSO_MODE:-local}"

# Para modo local, apenas URL local é necessária
if [ "$TURSO_MODE" = "local" ]; then
    export TURSO_LOCAL_URL="${TURSO_LOCAL_URL:-http://127.0.0.1:8080}"
    
    # Verificar se servidor Turso local está rodando
    if ! curl -s "$TURSO_LOCAL_URL" >/dev/null 2>&1; then
        echo "⚠️  Servidor Turso local não está rodando em $TURSO_LOCAL_URL" >&2
        echo "🚀 Iniciando turso dev..." >&2
        turso dev >/dev/null 2>&1 &
        sleep 2
    fi
else
    # Para modo cloud/hybrid, precisamos das credenciais
    if [ -z "$TURSO_API_TOKEN" ] || [ -z "$TURSO_ORGANIZATION" ]; then
        echo "❌ Modo $TURSO_MODE requer TURSO_API_TOKEN e TURSO_ORGANIZATION" >&2
        exit 1
    fi
fi

# Compilar se necessário
if [ ! -f "dist/index-hybrid.js" ]; then
    echo "🔨 Compilando..." >&2
    ./build-hybrid.sh >/dev/null 2>&1
fi

# Executar servidor híbrido
echo "🚀 Iniciando MCP Turso em modo $TURSO_MODE..." >&2
exec node dist/index-hybrid.js