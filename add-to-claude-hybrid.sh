#!/bin/bash

# Adicionar MCP Turso Híbrido ao Claude Code
echo "🚀 Adicionando MCP Turso Híbrido ao Claude Code"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cd "$(dirname "$0")"

# Copiar .env.local se não existir .env
if [ ! -f ".env" ] && [ -f ".env.local" ]; then
    cp .env.local .env
    echo "✅ Usando configuração local (.env.local)"
fi

# Compilar versão híbrida
echo "🔨 Compilando versão híbrida..."
./build-hybrid.sh

# Remover configuração antiga
claude mcp remove turso >/dev/null 2>&1

# Adicionar ao Claude Code
echo "📦 Adicionando ao Claude Code..."
claude mcp add turso ./start-hybrid.sh

echo ""
echo "✅ MCP Turso Híbrido adicionado!"
echo ""
echo "🎯 Modo atual: LOCAL (usando servidor em 127.0.0.1:8080)"
echo ""
echo "📝 Para mudar o modo, edite .env e configure:"
echo "   TURSO_MODE=local   # Para usar servidor local"
echo "   TURSO_MODE=cloud   # Para usar Turso Cloud (requer credenciais)"
echo "   TURSO_MODE=hybrid  # Para usar ambos"
echo ""
echo "🔧 Ferramentas disponíveis:"
echo "   - execute_read_only_query"
echo "   - execute_query"
echo "   - list_databases"
echo "   - get_database_info"