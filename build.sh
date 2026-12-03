#!/bin/sh
# Gera dist/viacep.oxid usando só o Docker.
set -eu
cd "$(dirname "$0")"
docker build --output type=local,dest=dist .
echo "Pacote: dist/viacep.oxid"
