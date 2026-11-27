#!/usr/bin/env bash
# Empaqueta datapack/ en un .zip estándar (pack.mcmeta en la raíz) y lo copia al mundo de prueba.
# Uso: ./build.sh [version]   ej: ./build.sh v116
set -euo pipefail
cd "$(dirname "$0")"
VER="${1:-dev}"
NAME="DKE_TrueEnding_Ultimate_${VER}.zip"
WORLD_DP="/home/ender/.local/share/PrismLauncher/instances/dragontest/minecraft/saves/New World/datapacks"
mkdir -p dist
rm -f "dist/$NAME"
(cd datapack && zip -qr -X "../dist/$NAME" pack.mcmeta data $( [ -f pack.png ] && echo pack.png ))
echo "Creado dist/$NAME"
if [ "${INSTALL:-1}" = "1" ] && [ -d "$WORLD_DP" ]; then
  rm -f "$WORLD_DP"/DKE_TrueEnding_Ultimate_*.zip
  cp "dist/$NAME" "$WORLD_DP/"
  echo "Instalado en el mundo de prueba"
fi
