# ender_attacks:bilinear/start   Dos planos cruzados gigantes en el centro de la isla del End. 1 s de aviso (linea del suelo) + #active ticks (20 s) activos.
# Llamable desde cualquier dimension (todo se ejecuta en el End). Si ya esta activo no hace nada.
function ender_attacks:bilinear/init
execute if score #run ender_bil matches 1 run return fail
# limpieza de restos de ejecuciones anteriores (evita duplicados)
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=bl_core]
execute in minecraft:the_end run kill @e[type=minecraft:item_display,tag=bl_ball]
scoreboard players set #run ender_bil 1
scoreboard players set #t ender_bil 0
scoreboard players operation #endtick ender_bil = #active ender_bil
scoreboard players add #endtick ender_bil 20
execute store result storage ender_attacks:bilinear core.y int 1 run scoreboard players get #base_y ender_bil
function ender_attacks:bilinear/summon_core with storage ender_attacks:bilinear core
function ender_attacks:bilinear/loop
