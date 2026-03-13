#!/bin/bash

# Adiciona o diretório de binários do MiKTeX ao PATH se existir
MIKTEX_PATH="/Users/paulocesar/bin"
if [ -d "$MIKTEX_PATH" ]; then
    export PATH="$MIKTEX_PATH:$PATH"
fi

# Nome do arquivo principal sem extensão
MAIN_FILE="tempufla_main"

# Verifica se pdflatex existe
if ! command -v pdflatex &> /dev/null
then
    echo "ERRO: pdflatex não foi encontrado no seu PATH."
    echo "Certifique-se de que o TeX Live ou MiKTeX está instalado."
    exit 1
fi

echo "--- Iniciando Compilação ---"

# 1. Primeira passada do pdflatex
echo "1/5 Passada 1: pdflatex..."
pdflatex -interaction=nonstopmode $MAIN_FILE.tex

# 2. Compilar bibliografia (BibTeX)
echo "2/5 Compilando bibliografia (bibtex)..."
bibtex $MAIN_FILE

# 3. Compilar glossários e índices
if command -v makeglossaries &> /dev/null
then
    echo "3/5 Compilando glossários (makeglossaries)..."
    makeglossaries $MAIN_FILE
else
    echo "AVISO: makeglossaries não encontrado. Glossários podem não aparecer."
fi

# 4. Segunda passada do pdflatex para resolver referências
echo "4/5 Passada 2: pdflatex..."
pdflatex -interaction=nonstopmode $MAIN_FILE.tex

# 5. Terceira passada do pdflatex para finalizar o documento
echo "5/5 Passada 3: pdflatex..."
pdflatex -interaction=nonstopmode $MAIN_FILE.tex

echo "--- Compilação Finalizada! ---"
echo "O arquivo gerado deve estar em $MAIN_FILE.pdf"
