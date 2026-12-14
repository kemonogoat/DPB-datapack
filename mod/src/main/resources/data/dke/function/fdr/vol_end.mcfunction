# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v200: el volcan se desmorona: quita sus bloques (fdr/vb_rv) y su marcador / ejecutor: marcador dke.fdr.v / forzar: /function dke:force/furious_drill
execute as @e[type=minecraft:marker,tag=dke.fdr.vb,distance=..5] at @s run function dke:fdr/vb_rv
dpbvfx puff shard ~ ~2 ~ 1.5 1.5 1.5 0.3 120 1 3A1C06
dpbvfx puff smoke ~ ~2 ~ 1.5 1.5 1.5 0.05 40 1.2 2A2A2A
playsound minecraft:block.basalt.break hostile @a[distance=..64] ~ ~ ~ 3 0.5
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 1 0.8
kill @s
