# DPB mod 1.0.69: parte de FURIOUS BLAST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFA62E, blanco -> 2E9BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v129: devuelve el bloque a end stone y borra su marcador. Ejecutor: marcador dke.fbl.b. Forzar: /function dke:force/furious_blast
execute if block ~ ~ ~ minecraft:obsidian run setblock ~ ~ ~ minecraft:end_stone
execute if block ~ ~ ~ minecraft:crying_obsidian run setblock ~ ~ ~ minecraft:end_stone
# DPB mod 1.0.23: el bloque vuelve a end stone (VFX smoke morado). Forzar: /dpb attack furious_blast
dpbvfx smoke ~ ~0.6 ~ 8A5A19 0.6 2 14
# Ultimate v131: apaga el magic fire de la grieta. Forzar: /function dke:force/furious_blast
execute if entity @s[tag=dke.fbl.f] if block ~ ~1 ~ illagerinvasion:magic_fire run setblock ~ ~1 ~ minecraft:air
kill @s
