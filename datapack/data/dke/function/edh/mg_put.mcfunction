# Ultimate v216: FURIOUS EYE DASH: guarda el bloque en la columna a y=2 (clone), pone magma y crea el marcador dke.edh.mg (dura 400 ticks, edh/mg_rv lo devuelve) / ejecutor: rueda, en el centro del bloque / forzar: /function dke:force/furious_eye_dash
execute if block ~ ~ ~ #dke:osl_soft run return 0
execute if block ~ ~ ~ #dke:fdr_bad run return 0
execute if block ~ ~ ~ minecraft:magma_block run return 0
execute if block ~ ~ ~ minecraft:lava run return 0
execute if entity @e[type=minecraft:marker,tag=dke.fdk.rb,distance=..0.6,limit=1] run return 0
execute unless block ~ 2 ~ minecraft:air run return 0
clone ~ ~ ~ ~ ~ ~ ~ 2 ~
setblock ~ ~ ~ minecraft:magma_block
summon minecraft:marker ~ ~ ~ {Tags:["dke.edh.mg","dke.edh.mgn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.edh.mgn] dke.edht 400
tag @e[type=minecraft:marker,tag=dke.edh.mgn] remove dke.edh.mgn
particle minecraft:lava ~ ~0.6 ~ 0.2 0 0.2 0 1 force @a[distance=..96]
