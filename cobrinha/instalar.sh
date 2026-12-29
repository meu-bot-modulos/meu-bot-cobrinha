#!/bin/sh
# Liga o módulo. O jogo da cobrinha já vem dentro do meu-bot: este módulo só diz ao app que, nesta máquina, a cobrinha
# ocupa a tela quando todas as abas fecham. Não sobe serviço, não instala nada, não lê chave e não põe nada no turno do
# agente.
# Quem roda é o meu-bot (página Módulos), neste Mac ou por SSH numa cópia desta pasta: nada aqui olha para fora dela.
# Recebe MODULO_DIR (pasta do módulo na máquina). Pode rodar de novo à vontade: versão nova chama de novo.
set -eu
AQUI=$(cd "$(dirname "$0")" && pwd)
. "$AQUI/config.sh"
: "${MODULO_DIR:?rode pelo meu-bot (página Módulos): falta MODULO_DIR}"
mkdir -p "$MODULO_DIR"
chmod go-rwx "$MODULO_DIR"
echo "$ID=ligado (com todas as abas fechadas, o meu-bot mostra a cobrinha nesta máquina)"
