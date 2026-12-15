#!/usr/bin/env bash
# Salva os posts no GitHub e publica em gustavomarchesim.com.
# Uso: ./publicar.sh ["mensagem do commit"]
set -euo pipefail
cd "$(dirname "$0")"

# Se o build falhar, nada é enviado.
hugo --gc --minify --cleanDestinationDir

git add content static
if ! git diff --cached --quiet; then
  git commit -m "${1:-Atualiza o conteúdo do blog}"
fi
git push
npx wrangler deploy
