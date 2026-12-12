---
title: "Como montei este blog"
date: 2026-12-12T12:00:00-03:00
summary: "Por que criei um blog começando do zero, e o que aprendi ao colocar ele no ar."
tags: ["hugo", "cloudflare", "estudos"]
---

Estou começando do zero em programação e criei este blog por dois motivos.

O primeiro é fixar o que estudo. O segundo é pressão: quando mostro para o
mundo o que estou fazendo, me sinto cobrado a dar resultado. É uma forma de
me forçar a estudar.

## O que usei

- **Hugo**, que transforma arquivos Markdown em um site. Escolhi pela simplicidade.
- **github-style**, um tema com a cara do GitHub.
- **Cloudflare Workers**, onde o site fica hospedado, com meu próprio domínio.

## O que foi difícil

### Colocar no ar

Fiz o `git push`, abri o site e nada tinha mudado. O push só manda o código
para o GitHub. No meu caso, publicar é outro passo:

```bash
hugo --cleanDestinationDir && npx wrangler deploy
```

O primeiro comando gera o site na pasta `public/`. O segundo envia essa pasta
para o Cloudflare.

Também aprendi a não pular o primeiro. Minha pasta `public/` tinha uma versão
de teste, cheia de links para `localhost:1313`, que só funcionam no meu
computador. Se eu enviasse aquilo, o site iria para o ar com links quebrados.

### Escrever

Falar sobre mim foi tão difícil quanto o deploy. Não sou bom com isso, então
pedi para ser entrevistado.

## Usei IA, sim

Quem me entrevistou foi o Claude Code. Ele ajudou a montar o blog, revisar as
mudanças, fazer os commits e descobrir por que o site não atualizava. Este
texto também saiu de uma entrevista: as respostas são minhas, e ele ajudou a
escrever.

## Próximos passos

Quero que cada `git push` publique o site sozinho. Depois, é seguir com o
objetivo principal: aprender TypeScript e Node.js, e registrar o caminho aqui.
