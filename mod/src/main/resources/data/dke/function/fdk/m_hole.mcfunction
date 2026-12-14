# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: guarda el bloque en la columna a y=2 (clone), pone lava y crea el marcador dke.fdk.rb que lo devuelve a los 20 s (fdk/rb_tick); no toca #dke:fdr_bad, lava ni bloques ya guardados / ejecutor: global (centro del bloque) / forzar: /function dke:force/furious_disk
execute if block ~ ~ ~ #dke:osl_soft run return 0
execute if block ~ ~ ~ #dke:fdr_bad run return 0
execute if block ~ ~ ~ minecraft:lava run return 0
execute if entity @e[type=minecraft:marker,tag=dke.fdk.rb,distance=..0.6,limit=1] run return 0
# DPB mod 1.0.6: el bloque lo guarda el mod (TempBlocks) y vuelve a los 15 s o con el reset
dpbhook tempblock ~ ~ ~ minecraft:lava 300
summon minecraft:marker ~ ~ ~ {Tags:["dke.fdk.rb","dke.fdk.rbn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.fdk.rbn] dke.fdk 300
tag @e[type=minecraft:marker,tag=dke.fdk.rbn] remove dke.fdk.rbn
