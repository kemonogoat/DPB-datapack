# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v132: devuelve el bloque a end stone y borra su marcador. Ejecutor: marcador dke.sd.fb. Forzar: /function dke:force/soul_drill
execute if block ~ ~ ~ minecraft:obsidian run setblock ~ ~ ~ minecraft:end_stone
execute if block ~ ~ ~ minecraft:crying_obsidian run setblock ~ ~ ~ minecraft:end_stone
dpbvfx puff shard ~ ~0.6 ~ 0.3 0.05 0.3 0 4 1 00343A
kill @s
