#!/usr/bin/env bash
# Empaqueta datapack/ y resourcepack/ en .zip estandar (pack.mcmeta en la raiz) y los instala en la instancia de prueba.
# Uso: ./build.sh [version]   ej: ./build.sh v117      (INSTALL=0 para no instalar)
set -euo pipefail
cd "$(dirname "$0")"
VER="${1:-dev}"
DP="Dragon Prime Battle_${VER}.zip"
RP="EPB Resources.zip"
INST="/home/ender/.local/share/PrismLauncher/instances/dragontest/minecraft"
mkdir -p dist
rm -f "dist/$DP" "dist/$RP"
(cd datapack && zip -qr -X "../dist/$DP" .)
(cd resourcepack && zip -qr -X "../dist/$RP" .)
echo "Creados dist/$DP y dist/$RP"
if [ "${INSTALL:-1}" = "1" ] && [ -d "$INST" ]; then
  rm -f "$INST/saves/New World/datapacks"/Dragon\ Prime\ Battle_*.zip "$INST/saves/New World/datapacks"/DKE_TrueEnding_Ultimate_*.zip
  cp "dist/$DP" "$INST/saves/New World/datapacks/"
  cp "dist/$RP" "$INST/resourcepacks/"
  echo "Instalados en la instancia (datapack: /reload | resourcepack: F3+T)"
fi
