# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# Ultimate v200: fondo del crater: bloque de magma (marcador dke.fdr.vb) / ejecutor: posicion del bloque / forzar: /function dke:force/furious_drill
execute unless block ~ ~ ~ #minecraft:replaceable run return 0
execute align xyz positioned ~0.5 ~0.5 ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["dke.fdr.vb"]}
setblock ~ ~ ~ minecraft:magma_block
