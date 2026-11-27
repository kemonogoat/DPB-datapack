# v116: las barras pasan de ocultas a visibles: nombre, color y estilo al instante. Ejecutor: global (compat/bar_keep)
execute as @e[type=minecraft:ender_dragon,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run function dke:compat/phase_name
execute as @e[type=minecraft:ender_dragon,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run function dke:compat/bar_show
# raid en curso / Chimera Blaze: restaura su barra (mientras estaba oculta se borraba cada tick)
execute if score $rd dke.raid matches 1 run bossbar set dke:raid name {"text":"Set of Fools - Raid","color":"red"}
execute if score $rd dke.raid matches 1 run bossbar set dke:raid color red
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run bossbar set dke:raid name {"text":"CHIMERA BLAZE","color":"red","bold":true}
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run bossbar set dke:raid color red
execute if entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run bossbar set dke:raid max 500
