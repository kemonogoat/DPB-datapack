# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v200: capa 0 del volcan (5 de ancho, 4 de alto, crater con magma) que sube; levanta al jugador que este encima / ejecutor: marcador dke.fdr.v / forzar: /function dke:force/furious_drill
execute positioned ~-2.5 ~-0.5 ~-2.5 as @a[gamemode=!spectator,dx=4,dy=4,dz=4] at @s run tp @s ~ ~1.2 ~
execute positioned ~-2 ~0 ~-1 run function dke:fdr/vb
execute positioned ~-2 ~0 ~0 run function dke:fdr/vb
execute positioned ~-2 ~0 ~1 run function dke:fdr/vb
execute positioned ~-1 ~0 ~-2 run function dke:fdr/vb
execute positioned ~-1 ~0 ~-1 run function dke:fdr/vb
execute positioned ~-1 ~0 ~0 run function dke:fdr/vb
execute positioned ~-1 ~0 ~1 run function dke:fdr/vb
execute positioned ~-1 ~0 ~2 run function dke:fdr/vb
execute positioned ~0 ~0 ~-2 run function dke:fdr/vb
execute positioned ~0 ~0 ~-1 run function dke:fdr/vb
execute positioned ~0 ~0 ~0 run function dke:fdr/vb
execute positioned ~0 ~0 ~1 run function dke:fdr/vb
execute positioned ~0 ~0 ~2 run function dke:fdr/vb
execute positioned ~1 ~0 ~-2 run function dke:fdr/vb
execute positioned ~1 ~0 ~-1 run function dke:fdr/vb
execute positioned ~1 ~0 ~0 run function dke:fdr/vb
execute positioned ~1 ~0 ~1 run function dke:fdr/vb
execute positioned ~1 ~0 ~2 run function dke:fdr/vb
execute positioned ~2 ~0 ~-1 run function dke:fdr/vb
execute positioned ~2 ~0 ~0 run function dke:fdr/vb
execute positioned ~2 ~0 ~1 run function dke:fdr/vb
playsound minecraft:block.basalt.place hostile @a[distance=..64] ~ ~ ~ 2 0.5
dpbvfx puff shard ~ ~0 ~ 1.5 0.3 1.5 0.2 30 1 3A1C06
