#!/usr/bin/env bash
# Dragon Prime Battle: compila el mod. DPB mod 1.0.27: un solo .jar con todo (codigo Java, funciones, sonidos, musica,
# modelos y texturas); ya no hay resourcepack aparte.
# Uso: ./build.sh            -> dist/DragonPrimeBattle-1.21.1-<version>.jar (y lo instala en la instancia testing)
#      INSTALL=0 ./build.sh  -> sin instalar
# Al instalar quita lo viejo: el datapack y el resourcepack sueltos de versiones anteriores.
set -euo pipefail
cd "$(dirname "$0")"
INST="/home/ender/.local/share/PrismLauncher/instances/testing/minecraft"
mkdir -p dist
(cd mod && ./gradlew --no-daemon -q build)
JAR=$(ls -t mod/build/libs/DragonPrimeBattle-1.21.1-*.jar | head -1)
rm -f dist/DragonPrimeBattle-*.jar dist/DPB-resources.zip
cp "$JAR" dist/
echo "Creado dist/$(basename "$JAR")"
if [ "${INSTALL:-1}" = "1" ] && [ -d "$INST" ]; then
  rm -f "$INST/mods"/DragonPrimeBattle-*.jar "$INST/mods"/dpb_ai-*.jar
  cp "$JAR" "$INST/mods/"
  for W in "$INST/saves"/*/; do
    rm -f "$W/datapacks/DPB-datapack.zip" "$W/datapacks"/DKE_TrueEnding_Ultimate_*.zip "$W/datapacks"/Dragon\ Prime\ Battle_*.zip
  done
  rm -rf "$INST/resourcepacks/DragonPrimeBattle Resources.zip" "$INST/resourcepacks/EPB Resources.zip" \
         "$INST/resourcepacks/DPB-resources.zip" "$INST/resourcepacks/DPB Resources"
  echo "Instalado en la instancia testing (reinicia Minecraft para cargar el mod)"
fi
