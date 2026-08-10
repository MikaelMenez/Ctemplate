#!/bin/bash

# Verifica se foi passado um argumento
if [ -z "$1" ]; then
  echo "Uso: $0 <arquivo.c>"
  exit 1
fi

# Define o diretório de saída
OUTPUT_DIR="out"

# Cria a pasta /out caso não exista
mkdir -p "$OUTPUT_DIR"

# Extrai o nome do arquivo sem a extensão
ARQUIVO_C="$1"
NOME_EXEC=$(basename "$ARQUIVO_C" .c)
EXEC_PATH="$OUTPUT_DIR/$NOME_EXEC"

# Compila o arquivo C usando o padrão rigoroso C11 e flags de aviso estritas
echo "Compilando $ARQUIVO_C para $EXEC_PATH..."
gcc -std=c11 -Wall -Wextra -pedantic -Werror "$ARQUIVO_C" -o "$EXEC_PATH"

# Se a compilação for bem-sucedida, executa o programa
if [ $? -eq 0 ]; then
  echo "Compilação bem-sucedida! Executando..."
  echo "-----------------------------------"
  ./"$EXEC_PATH"
  echo "
-----------------------------------"
else
  echo "Erro durante a compilação."
  exit 1
fi
