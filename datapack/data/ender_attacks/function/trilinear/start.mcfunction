# ender_attacks:trilinear/start   Cubo gigante de 80x80 (techo a +40) sobre la arena del End. 1 s de aviso (aristas del suelo) + #active ticks (20 s) activo.
# Llamable desde cualquier dimension (todo se ejecuta en el End). Si ya esta activo no hace nada.
function ender_attacks:trilinear/init
execute if score #run ender_tri matches 1 run return fail
# limpieza de restos de ejecuciones anteriores (evita duplicados de paredes/cremas/marcador)
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=tl_core]
execute in minecraft:the_end run kill @e[type=minecraft:item_display,tag=tl_ball]
execute in minecraft:the_end run kill @e[type=minecraft:item_display,tag=tl_surf]
scoreboard players set #run ender_tri 1
scoreboard players set #t ender_tri 0
scoreboard players operation #endtick ender_tri = #active ender_tri
scoreboard players add #endtick ender_tri 20
execute store result storage ender_attacks:trilinear core.y int 1 run scoreboard players get #base_y ender_tri
function ender_attacks:trilinear/summon_core with storage ender_attacks:trilinear core
function ender_attacks:trilinear/loop
