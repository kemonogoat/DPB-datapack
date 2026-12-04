#!/usr/bin/env bash
# Empaqueta datapack/ y resourcepack/ en .zip estandar (pack.mcmeta en la raiz) y los instala en la instancia testing.
# Uso: ./build.sh [version]   (la version va en pack.mcmeta; los zips se llaman siempre DPB-datapack.zip y DPB-resources.zip). INSTALL=0 para no instalar
set -euo pipefail
cd "$(dirname "$0")"
VER="${1:-dev}"
DP="DPB-datapack.zip"
RP="DPB-resources.zip"
INST="/home/ender/.local/share/PrismLauncher/instances/testing/minecraft"
mkdir -p dist
rm -f "dist/$DP" "dist/$RP"
(cd datapack && zip -qr -X "../dist/$DP" .)
(cd resourcepack && zip -qr -X "../dist/$RP" .)
echo "Creados dist/$DP y dist/$RP"
if [ "${INSTALL:-1}" = "1" ] && [ -d "$INST" ]; then
  rm -f "$INST/saves/New World/datapacks"/DKE_TrueEnding_Ultimate_*.zip "$INST/saves/New World/datapacks"/Dragon\ Prime\ Battle_*.zip "$INST/saves/New World/datapacks/$DP"
  rm -f "$INST/resourcepacks/DragonPrimeBattle Resources.zip" "$INST/resourcepacks/EPB Resources.zip"
  cp "dist/$DP" "$INST/saves/New World/datapacks/"
  cp "dist/$RP" "$INST/resourcepacks/"
  echo "Instalados en la instancia (datapack: /reload | resourcepack: F3+T)"
fi
