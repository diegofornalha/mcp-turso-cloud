#!/bin/bash

# Script para testar o MCP Turso Cloud
# Uso: ./test.sh

echo "🧪 Testando MCP Turso Cloud"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Cores para output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Verificar se estamos no diretório correto
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# Verificar se o projeto foi compilado
if [ ! -d "dist" ]; then
    echo -e "${YELLOW}⚠️  Projeto não compilado. Compilando...${NC}"
    npm run build
    if [ $? -ne 0 ]; then
        echo -e "${RED}❌ Erro na compilação${NC}"
        exit 1
    fi
fi

echo -e "${BLUE}🔍 Testando servidor MCP...${NC}"

# Teste 1: Listar ferramentas
echo -e "${BLUE}📋 Teste 1: Listar ferramentas${NC}"
TOOLS_RESPONSE=$(echo '{"jsonrpc": "2.0", "id": 1, "method": "tools/list", "params": {}}' | node dist/index.js 2>/dev/null)
if echo "$TOOLS_RESPONSE" | jq -e '.result.tools' >/dev/null 2>&1; then
    TOOL_COUNT=$(echo "$TOOLS_RESPONSE" | jq -r '.result.tools | length')
    echo -e "  ${GREEN}✅ $TOOL_COUNT ferramentas encontradas${NC}"
else
    echo -e "  ${RED}❌ Erro ao listar ferramentas${NC}"
    echo "$TOOLS_RESPONSE"
    exit 1
fi

# Teste 2: Listar bancos
echo -e "${BLUE}🗄️  Teste 2: Listar bancos${NC}"
DATABASES_RESPONSE=$(echo '{"jsonrpc": "2.0", "id": 2, "method": "tools/call", "params": {"name": "list_databases", "arguments": {}}}' | node dist/index.js 2>/dev/null)
if echo "$DATABASES_RESPONSE" | jq -e '.result.content' >/dev/null 2>&1; then
    echo -e "  ${GREEN}✅ Bancos listados com sucesso${NC}"
    echo "$DATABASES_RESPONSE" | jq -r '.result.content[0].text' | head -3
else
    echo -e "  ${YELLOW}⚠️  Erro ao listar bancos (pode ser normal se não houver bancos)${NC}"
fi

# Teste 3: Listar tabelas
echo -e "${BLUE}📊 Teste 3: Listar tabelas${NC}"
TABLES_RESPONSE=$(echo '{"jsonrpc": "2.0", "id": 3, "method": "tools/call", "params": {"name": "list_tables", "arguments": {"database": "cursor10x-memory"}}}' | node dist/index.js 2>/dev/null)
if echo "$TABLES_RESPONSE" | jq -e '.result.content' >/dev/null 2>&1; then
    echo -e "  ${GREEN}✅ Tabelas listadas com sucesso${NC}"
    echo "$TABLES_RESPONSE" | jq -r '.result.content[0].text' | head -5
else
    echo -e "  ${YELLOW}⚠️  Erro ao listar tabelas (pode ser normal se não houver tabelas)${NC}"
fi

# Teste 4: Query de teste
echo -e "${BLUE}🔍 Teste 4: Query de teste${NC}"
QUERY_RESPONSE=$(echo '{"jsonrpc": "2.0", "id": 4, "method": "tools/call", "params": {"name": "execute_read_only_query", "arguments": {"query": "SELECT 1 as test", "database": "cursor10x-memory"}}}' | node dist/index.js 2>/dev/null)
if echo "$QUERY_RESPONSE" | jq -e '.result.content' >/dev/null 2>&1; then
    echo -e "  ${GREEN}✅ Query executada com sucesso${NC}"
    echo "$QUERY_RESPONSE" | jq -r '.result.content[0].text' | head -3
else
    echo -e "  ${YELLOW}⚠️  Erro na query (pode ser normal se o banco não estiver configurado)${NC}"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${GREEN}✅ Testes concluídos!${NC}"
echo ""
echo -e "${BLUE}📚 Próximos passos:${NC}"
echo "  1. Se todos os testes passaram, o MCP está funcionando"
echo "  2. Reinicie o Cursor para carregar o MCP"
echo "  3. Use as ferramentas com prefixo mcp__turso__"
echo ""
echo -e "${BLUE}🧪 Para monitoramento contínuo:${NC}"
echo "  ./monitor.sh" 