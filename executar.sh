#!/bin/sh
# Roda o simulador com um comando só (Linux/macOS): compila o núcleo em C se
# ainda não estiver compilado, instala o Flask num ambiente próprio (.venv),
# sobe o servidor e abre o navegador. Para parar: Ctrl+C.
set -e
cd "$(dirname "$0")"
PORTA="${PORTA:-5000}"
export PORTA

if [ ! -x build/TrabalhoComputabilidade ] && [ ! -x cmake-build-debug/TrabalhoComputabilidade ]; then
    echo "Compilando o núcleo em C..."
    mkdir -p build
    gcc -std=c11 -O2 -o build/TrabalhoComputabilidade src/*.c
fi

if [ ! -d .venv ]; then
    echo "Criando o ambiente Python (.venv)..."
    python3 -m venv .venv
fi
.venv/bin/python -m pip install -q -r requirements.txt

# Abre o navegador quando o servidor já estiver no ar.
( sleep 2; xdg-open "http://127.0.0.1:$PORTA" >/dev/null 2>&1 || open "http://127.0.0.1:$PORTA" >/dev/null 2>&1 || true ) &
exec .venv/bin/python servidor/app.py
