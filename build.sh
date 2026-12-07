#!/usr/bin/env bash
# Dragon Prime Battle: compila el mod (un solo .jar con el codigo Java y el datapack) y empaqueta el resourcepack.
# Uso: ./build.sh            -> dist/DragonPrimeBattle-1.21.1-<version>.jar y dist/DPB-resources.zip
#      INSTALL=0 ./build.sh  -> sin instalar en la instancia testing
# El datapack (datapack/) ya va dentro del .jar: se quita el DPB-datapack.zip suelto de los mundos para que no se cargue dos veces.
set -euo pipefail
cd "$(dirname "$0")"
RP="DPB-resources.zip"
INST="/home/ender/.local/share/PrismLauncher/instances/testing/minecraft"
mkdir -p dist
(cd mod && ./gradlew --no-daemon -q build)
JAR=$(ls -t mod/build/libs/DragonPrimeBattle-1.21.1-*.jar | head -1)
rm -f dist/DragonPrimeBattle-*.jar "dist/$RP"
cp "$JAR" dist/
(cd resourcepack && zip -qr -X "../dist/$RP" .)
echo "Creados dist/$(basename "$JAR") y dist/$RP"
if [ "${INSTALL:-1}" = "1" ] && [ -d "$INST" ]; then
  rm -f "$INST/mods"/DragonPrimeBattle-*.jar "$INST/mods"/dpb_ai-*.jar
  cp "$JAR" "$INST/mods/"
  for W in "$INST/saves"/*/; do
    rm -f "$W/datapacks/DPB-datapack.zip" "$W/datapacks"/DKE_TrueEnding_Ultimate_*.zip "$W/datapacks"/Dragon\ Prime\ Battle_*.zip
  done
  rm -f "$INST/resourcepacks/DragonPrimeBattle Resources.zip" "$INST/resourcepacks/EPB Resources.zip"
  cp "dist/$RP" "$INST/resourcepacks/"
  echo "Instalado en la instancia testing (reinicia Minecraft para cargar el mod)"
fi
