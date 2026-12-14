# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# Ultimate v200: pone un bloque del volcan (obsidiana o llorosa) solo si el sitio esta libre y deja el marcador dke.fdr.vb para quitarlo al final / ejecutor: posicion del bloque / forzar: /function dke:force/furious_drill
execute unless block ~ ~ ~ #minecraft:replaceable run return 0
execute align xyz positioned ~0.5 ~0.5 ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["dke.fdr.vb"]}
execute if predicate dke:chance40 run return run setblock ~ ~ ~ minecraft:crying_obsidian
setblock ~ ~ ~ minecraft:obsidian
