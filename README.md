# meu-bot-cobrinha

[![MBP 1](https://img.shields.io/badge/MBP-1-2f6feb)](https://github.com/meu-bot-modulos/meu-bot-protocol)

O módulo **Jogo da cobrinha** do [meu-bot](https://agentesgrok.com), num repositório só dele, para entrar no app pelo link:
página **Módulos › Meus módulos › Importar pelo link**.

Com este módulo ligado, fechar todas as abas do meu-bot mostra a **cobrinha** no lugar da página Módulos: um
passatempo para enquanto o agente trabalha. As setas ou W A S D viram a cobrinha, e segurar a tecla acelera.

## Como incluir

1. No app, abra **Módulos** e, em **Módulos gratuitos**, clique em **Instalar** no cartão **Jogo da cobrinha**.
   (Dá no mesmo colar `meu-bot-modulos/meu-bot-cobrinha` em **Meus módulos** e clicar em **Importar pelo link**.)
2. Confira a prévia (nome, versão, arquivos e commit) e clique em **Instalar**: o módulo já sai ligado.
3. Feche todas as abas: a cobrinha aparece.

Para tirar, desligue o módulo na ficha dele ou clique em **Remover**, em **Meus módulos**: a tela sem abas volta a ser
a página Módulos.

## O que precisa

- **Um meu-bot com abas.** Os apps de uma página só não têm tela sem abas, e neles o módulo não muda nada.

## O que o módulo faz na máquina

Nada além de existir. O jogo já vem dentro do meu-bot; o que o app olha é se este módulo está ligado na máquina da
janela (a marca que o próprio meu-bot grava em `~/.local/share/meu-bot/modulos/cobrinha`). Os scripts não sobem
serviço, não instalam nada, não leem chave e não põem nada no turno do agente.

| Arquivo | Para quê |
|---|---|
| `modulos.json` | a ficha do módulo (um módulo só, como o importar pelo link pede) |
| `cobrinha/instalar.sh` | liga: garante a pasta do módulo e avisa |
| `cobrinha/desinstalar.sh` | desliga: só avisa, porque não há o que desfazer |
| `cobrinha/config.sh` | o que os dois scripts dividem (o identificador) |
| `cobrinha/CHANGELOG.md` | o que mudou em cada versão |

## Para quem mexe aqui

```sh
npm test
```

Os testes rodam os dois scripts numa casa de mentira (um `HOME` temporário), sem tocar no meu-bot de quem testa. Ao
mudar o módulo, suba a `versao` no `modulos.json` e no `package.json` e escreva a seção dela em cima do
`cobrinha/CHANGELOG.md`.

Licença MIT.
