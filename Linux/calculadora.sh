#!/bin/bash

echo 'Iniciando Script'

sudo apt update -y
sudo apt install -y python3

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

python3 "$SCRIPT_DIR/calculadora.py"
