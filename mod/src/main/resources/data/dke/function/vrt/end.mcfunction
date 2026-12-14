# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
kill @e[type=minecraft:creeper,tag=dke.vrt.cre]
kill @e[type=minecraft:marker,tag=dke.vrt.fig]
kill @e[type=minecraft:item_display,tag=dke.vrv.bc]
scoreboard players set $v dke.vrt 0
scoreboard players set $fv dke.vrt 0
scoreboard players set $fvv dke.vrt 0
kill @e[type=minecraft:item_display,tag=dke.vrt.eye]
tag @a remove dke.vrt.t
tag @e[type=minecraft:ender_dragon,tag=dke.vrt.d] remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.vrt.d] remove dke.vrt.d
scoreboard players set $act dke.vrt 0
scoreboard players set $t dke.vrt 0
scoreboard players set $ai dke.vrt 0
scoreboard players set $cd dke.vrt 20
