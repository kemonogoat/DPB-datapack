# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v132: el bloque lanzado se rompe. Ejecutor: block_display dke.sd.p. Forzar: /function dke:force/soul_drill
dpbvfx puff shard ~ ~0.2 ~ 0.2 0.2 0.2 0 12 1 00343A
playsound minecraft:block.stone.break hostile @a[distance=..32] ~ ~ ~ 1 0.7
# Ultimate v135: destello pequeno y trozo de obsidiana que se queda unos segundos. Forzar: /function dke:force/soul_drill
dpbvfx puff spark ~ ~0.3 ~ 0.1 0.1 0.1 0.15 6 1 FFA96A
dpbvfx puff spark ~ ~0.3 ~ 0.2 0.1 0.2 0.3 6 1 A0E8FF
execute positioned over motion_blocking run summon minecraft:block_display ~ ~ ~ {Tags:["dke.sd.ch","dke.sd.chn"],block_state:{Name:"minecraft:obsidian"},view_range:4f,transformation:{translation:[-0.2f,0f,-0.2f],left_rotation:[0.2f,0.1f,0f,0.97f],scale:[0.4f,0.3f,0.4f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players set @e[type=minecraft:block_display,tag=dke.sd.chn] dke.sdi 0
tag @e[type=minecraft:block_display,tag=dke.sd.chn] remove dke.sd.chn
kill @s
