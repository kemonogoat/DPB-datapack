# DPB mod 1.0.69: parte de FURIOUS BLAST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFA62E, blanco -> 2E9BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: grietas moradas con VFX (fx crack, 152 ticks, se encogen al final), chispas y humo en vez de particulas. Ejecutor: marcador dke.lzr.zone. Forzar: /dpb attack furious_blast
# Ultimate v131: suelo de 12x12 con linea de magic fire. Antes v130: impacto de FURIOUS BLAST: suelo agrietado de 8x8 (1 de 4 formas al azar) de obsidiana / llorosa con grietas moradas, y 5 minas (3 veces mas lejos en la ultima explosion). Ejecutor: marcador dke.lzr.zone (en el suelo). Forzar: /function dke:force/furious_blast
summon minecraft:marker ~ ~ ~ {Tags:["dke.fbl.z","dke.fbl.zn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.fbl.zn] dke.fbl 0
execute store result score $fv dke.fbl run random value 1..4
execute if score $fv dke.fbl matches 1 run tag @e[type=minecraft:marker,tag=dke.fbl.zn] add dke.fbl.v1
execute if score $fv dke.fbl matches 2 run tag @e[type=minecraft:marker,tag=dke.fbl.zn] add dke.fbl.v2
execute if score $fv dke.fbl matches 3 run tag @e[type=minecraft:marker,tag=dke.fbl.zn] add dke.fbl.v3
execute if score $fv dke.fbl matches 4 run tag @e[type=minecraft:marker,tag=dke.fbl.zn] add dke.fbl.v4
tag @e[type=minecraft:marker,tag=dke.fbl.zn] remove dke.fbl.zn
execute if score $fv dke.fbl matches 1 run function dke:fbl/sh_1
execute if score $fv dke.fbl matches 2 run function dke:fbl/sh_2
execute if score $fv dke.fbl matches 3 run function dke:fbl/sh_3
execute if score $fv dke.fbl matches 4 run function dke:fbl/sh_4
dpbvfx fx crack ~ ~ ~ ~ ~ ~ F29E2C 6 152
dpbvfx sparks ~ ~0.3 ~ FFA62E 30 0.6 24
dpbvfx smoke ~ ~0.3 ~ 50340E 2 6 40
playsound minecraft:block.respawn_anchor.deplete hostile @a[distance=..64] ~ ~ ~ 2 0.6
playsound minecraft:block.basalt.place hostile @a[distance=..64] ~ ~ ~ 2 0.5
function dke:fbl/launch
function dke:fbl/launch
function dke:fbl/launch
function dke:fbl/launch
function dke:fbl/launch
