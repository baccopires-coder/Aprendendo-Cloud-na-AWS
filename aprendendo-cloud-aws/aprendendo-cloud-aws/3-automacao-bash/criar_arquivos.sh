#!/bin/bash
# Cria 25 arquivos vazios por execução e continua a numeração
# a partir do maior número já existente.

NOME="bacco"
QTD=25

shopt -s nullglob
max=0

# Descobre o maior número já usado nos arquivos existentes
for arquivo in "${NOME}"[0-9]*; do
  num=${arquivo#"$NOME"}                 # remove o prefixo, sobra só o número
  if [[ $num =~ ^[0-9]+$ ]] && (( 10#$num > max )); then
    max=$((10#$num))
  fi
done

# Cria o próximo lote
for ((i = max + 1; i <= max + QTD; i++)); do
  touch "${NOME}${i}"
done

echo "Criados ${QTD} arquivos: ${NOME}$((max + 1)) até ${NOME}$((max + QTD))"
