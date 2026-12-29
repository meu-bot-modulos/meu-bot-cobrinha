#!/bin/sh
# Desliga o módulo: a tela sem abas do meu-bot volta a ser a página Módulos nesta máquina. Não há o que desfazer aqui: o
# instalador não grava nada além da pasta do módulo, que é do meu-bot.
set -eu
AQUI=$(cd "$(dirname "$0")" && pwd)
. "$AQUI/config.sh"
: "${MODULO_DIR:?rode pelo meu-bot (página Módulos): falta MODULO_DIR}"
echo "$ID=desligado (a tela sem abas volta a ser a página Módulos)"
