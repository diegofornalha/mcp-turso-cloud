#!/bin/bash

# Build da versão híbrida do MCP Turso
cd "$(dirname "$0")"

echo "🔨 Compilando versão híbrida do MCP Turso..."

# Compilar os arquivos híbridos
npx tsc src/index-hybrid.ts src/config-hybrid.ts src/clients/database-hybrid.ts \
  --outDir dist \
  --module ES2022 \
  --target ES2022 \
  --moduleResolution node \
  --esModuleInterop \
  --skipLibCheck \
  --strict

# Tornar executável
chmod +x dist/index-hybrid.js

echo "✅ Build concluído!"
echo ""
echo "📝 Para usar:"
echo "  Local:  TURSO_MODE=local ./start-hybrid.sh"
echo "  Cloud:  TURSO_MODE=cloud ./start-hybrid.sh"
echo "  Híbrido: TURSO_MODE=hybrid ./start-hybrid.sh"