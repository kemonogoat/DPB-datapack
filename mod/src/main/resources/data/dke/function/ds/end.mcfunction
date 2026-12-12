stopsound @a hostile dke:deathstrike.charge
stopsound @a hostile dke:deathstrike.laser
kill @e[type=minecraft:marker,tag=dke.ds]
dpbhook deathstrike clear
function dke:gsp/clear
tag @a remove dke.ds.t
scoreboard players set $sg dke.ds 0
execute as @e[type=minecraft:ender_dragon,tag=dke.ds.mark] run function dke:ds/unmark
scoreboard players set $act dke.ds 0
scoreboard players set $t dke.ds 0
scoreboard players set $ph dke.ds 1
scoreboard players operation $dcd dke.ds = $dcdn dke.ds
