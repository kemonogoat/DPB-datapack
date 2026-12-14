# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# DPB mod 1.0.33: apaga el aviso de lineas (uiring, vida 0) antes de quitar el marcador. Ejecutor: global. Forzar: /dpb attack ugly_impact y /dpb attack cp/stop
execute as @e[type=minecraft:marker,tag=dke.ui.c] at @s run dpbvfx lines uiring ~ ~ ~ 10 2 FF2E4D 0
kill @e[type=minecraft:marker,tag=dke.ui.c]
kill @e[type=minecraft:item_display,tag=dke.ui.sw]
tag @a remove dke.ui.hit
tag @a remove dke.ui.tg
execute as @e[type=minecraft:ender_dragon,tag=dke.ui.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.ui.mark] remove dke.ui.mark
scoreboard players set $act dke.ui 0
scoreboard players set $t dke.ui 0
