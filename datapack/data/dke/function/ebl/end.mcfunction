kill @e[type=minecraft:marker,tag=dke.ebl.c]
kill @e[type=minecraft:item_display,tag=dke.ebl.d,tag=!dke.ebl.bed]
execute as @e[type=minecraft:ender_dragon,tag=dke.ebl.mark] run function dke:ebl/unmark
tag @e[tag=dke.eb.hit] remove dke.eb.hit
scoreboard players set $act dke.ebl 0
scoreboard players set $t dke.ebl 0
scoreboard players operation $ecd dke.ebl = $ecdn dke.ebl
tag @a remove dke.ebl.t
scoreboard players reset @a dke.ebl
kill @e[type=minecraft:creeper,tag=dke.ebl.cre]
