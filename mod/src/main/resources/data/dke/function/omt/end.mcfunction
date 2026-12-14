# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
kill @e[tag=dke.omt]
kill @e[type=minecraft:creeper,tag=dke.omt.cre]
execute as @e[type=minecraft:ender_dragon,tag=dke.omt.mark] run function dke:omt/unmark
scoreboard players set $act dke.omt 0
scoreboard players set $t dke.omt 0
scoreboard players set $lethal dke.omt 0
scoreboard players set $ph dke.omt 1
scoreboard players operation $ocd dke.omt = $ocdn dke.omt
