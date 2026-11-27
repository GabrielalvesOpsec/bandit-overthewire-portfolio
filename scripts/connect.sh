#!/usr/bin/env bash

# Bandit SSH Connection Helper
# Autor: Gabriel dos Santos Alves

LEVEL=$1

if [ -z "$LEVEL" ]; then
    echo "Uso: $0 <nivel_do_bandit>"
    echo "Exemplo: $0 4"
    exit 1
fi

if ! [[ "$LEVEL" =~ ^[0-9]+$ ]] || [ "$LEVEL" -lt 0 ] || [ "$LEVEL" -gt 33 ]; then
    echo "Erro: O nível deve ser um número inteiro positivo (0 a 33)."
    exit 1
fi

HOST="bandit.labs.overthewire.org"
PORT=2220
USER="bandit$LEVEL"

echo "=========================================================="
echo "🛡️  Conectando ao OverTheWire Bandit - Nível $LEVEL"
echo "=========================================================="
echo "Servidor: $HOST"
echo "Porta:    $PORT"
echo "Usuário:  $USER"
echo "=========================================================="
echo "Dica: Caso seja solicitado, utilize a senha obtida no nível anterior."
echo "Executando: ssh $USER@$HOST -p $PORT"
echo "=========================================================="

ssh "$USER@$HOST" -p "$PORT"
