# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.34: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v216: FURIOUS EYE DASH: guarda el bloque en la columna a y=2 (clone), pone magma y crea el marcador dke.edh.mg (dura 400 ticks, edh/mg_rv lo devuelve) / ejecutor: rueda, en el centro del bloque / forzar: /function dke:force/furious_eye_dash
execute if block ~ ~ ~ #dke:osl_soft run return 0
execute if block ~ ~ ~ #dke:fdr_bad run return 0
execute if block ~ ~ ~ minecraft:magma_block run return 0
execute if block ~ ~ ~ minecraft:lava run return 0
execute if entity @e[type=minecraft:marker,tag=dke.fdk.rb,distance=..0.6,limit=1] run return 0
# DPB mod 1.0.6: el bloque lo guarda el mod (dpb.island.TempBlocks) y lo devuelve a los 15 s o al hacer reset (antes clone en y=2: si el marcador moria, el magma se quedaba)
dpbhook tempblock ~ ~ ~ minecraft:magma_block 300
summon minecraft:marker ~ ~ ~ {Tags:["dke.edh.mg","dke.edh.mgn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.edh.mgn] dke.edht 300
tag @e[type=minecraft:marker,tag=dke.edh.mgn] remove dke.edh.mgn
dpbvfx puff flame ~ ~0.6 ~ 0.2 0 0.2 0 1 1.4 FF5A00
