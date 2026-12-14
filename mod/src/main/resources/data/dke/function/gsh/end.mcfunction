# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
kill @e[type=minecraft:marker,tag=dke.gs.sp]
kill @e[type=minecraft:marker,tag=dke.gs.c]
kill @e[type=minecraft:marker,tag=dke.gs.top]
tag @a remove dke.gs.up
tag @a remove dke.gs.t
tag @e[type=minecraft:ender_dragon,tag=dke.gs.d] remove dke.gs.d
scoreboard players set $act dke.gs 0
scoreboard players set $ph dke.gs 0
scoreboard players set $t dke.gs 0
scoreboard players operation $gcd dke.gs = $gcdn dke.gs
# Ultimate v113: limpia rocas flotantes y la marca del cristal. Ejecutor: global.
kill @e[type=minecraft:item_display,tag=dke.gsr]
tag @e[type=minecraft:end_crystal] remove dke.gs.ec
# Ultimate v114: limpia las marcas del aterrizaje. Ejecutor: global.
tag @a remove dke.gs.air
tag @a remove dke.gs.ld
