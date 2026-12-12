---
title: "Olá, mundo!"
date: 2026-12-12T10:00:00-03:00
draft: false
summary: "Post de exemplo para testar o blog."
tags: ["geral"]
---

Este é um post de exemplo. Edite ou apague em `content/post/ola-mundo.md`.

## Código

```ts
function saudacao(nome: string): string {
  return `Olá, ${nome}!`;
}
```

## Lista e citação

1. Escrever em Markdown
2. Testar com `hugo server -D`
3. Publicar com `git push`
4. Publicar no meu dominio com `hugo --cleanDestinationDir && npx wrangler deploy`

> Uma citação de exemplo.

## Tabela

| Comando | O que faz |
|---|---|
| `hugo server -D` | Mostra o site local, com rascunhos |
| `hugo new post/meu-post.md` | Cria um post |
