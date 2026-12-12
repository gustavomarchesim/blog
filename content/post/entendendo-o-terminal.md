---
title: Entendendo o Terminal
date: 2026-12-12T18:11:28
draft: false
summary: Meus primeiros passos no bash, com um exercício de ls
tags:
  - geral
  - estudos
  - terminal
  - linux
---

O Bourne Again Shell (ou "bash", para os íntimos) pode ser uma dor de cabeça para quem está começando a programar ou até mesmo usar sistemas em que ele se faz presente, mas é inegável a importância de ter o mínimo de noção sobre como se localizar num terminal.

Antes de tudo, vale separar os nomes: o terminal é a janela onde digitamos, o shell é o programa que interpreta os comandos, e o bash é um dos shells que existem (zsh e fish são outros).

O shell é provavelmente uma das formas mais diretas de interagir com o sistema, uma vez que faz o "meio de campo" entre nós e ele.

## O "problema"

- O bash tem uma sintaxe complexa à primeira vista, o que aumenta um pouco a curva de aprendizagem.
- Aprender sozinho acaba sendo bem mais difícil do que o esperado, criando um buraco de coelho de leituras de `man` para entender comandos.

## A "solução"

A minha solução foi fazer uso de um material incrível do MIT que fala exatamente sobre isso, de uma forma mais descontraída: o [Missing Semester](https://missing.csail.mit.edu/) (em inglês).

## Na prática: um exercício com `ls`

O Missing Semester propõe um exercício de fixação em que precisamos de uma saída do `ls` de uma forma específica:

- Incluir todos os arquivos, até mesmo os ocultos
- Mostrar os tamanhos em formato legível (por exemplo, 454M em vez de 454279954)
- Ordenar os arquivos do mais recente para o mais antigo
- Colorir a saída

O exemplo dado por eles foi:

```text
 -rw-r--r--   1 user group 1.1M Jan 14 09:53 baz
 drwxr-xr-x   5 user group  160 Jan 14 09:53 .
 -rw-r--r--   1 user group  514 Jan 14 06:42 bar
 -rw-r--r--   1 user group 106M Jan 13 12:12 foo
 drwx------+ 47 user group 1.5K Jan 12 18:08 ..
```

Depois de ler a página `man` do `ls` por cerca de 10 minutos, cheguei em uma solução:

```bash
ls -la --human-readable -t --color=auto
```

Numa pasta de exemplo, ela me dá uma saída assim (as cores só aparecem no terminal):

```text
total 103M
-rw-r--r-- 1 user group 1.1M Dec 12 09:53 foto.png
drwxr-xr-x 3 user group  140 Dec 12 09:50 .
drwxr-xr-x 2 user group   40 Dec 11 18:20 projetos
-rw-r--r-- 1 user group  514 Dec 11 06:42 anotacoes.txt
-rw-r--r-- 1 user group 102M Dec 10 12:12 video.mp4
-rw-r--r-- 1 user group 4.2K Dec  8 21:05 .config-exemplo
drwxr-xr-x 3 user group   60 Dec  7 18:08 ..
```

Ao destrinchar o comando, temos:

- `-la`: são duas opções juntas. O `-l` usa o formato longo (permissões, dono, tamanho e data), e o `-a` lista todos os arquivos, até mesmo os que estão escondidos.
- `--human-readable`: mostra o tamanho dos arquivos de forma mais amigável, com unidades como K, M e G.
- `-t`: ordena pela data de modificação, com o mais recente em primeiro lugar.
- `--color=auto`: colore a saída só quando ela vai para um terminal. Se for para um arquivo ou outro comando, ela sai sem cores.

Dá para escrever o mesmo comando de forma mais curta, já que `-h` é a abreviação de `--human-readable`:

```bash
ls -laht --color=auto
```

O post é basicamente esse, estou começando a me habituar com comandos mais complexos do shell. Nos próximos posts, posso (ou não) colocar algumas coisas que aprendi e achei interessantes.
