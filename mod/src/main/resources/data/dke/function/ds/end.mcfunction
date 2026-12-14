# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
stopsound @a hostile dke:deathstrike.charge
# DPB mod 1.0.30: tambien corta el laser nuevo dke:fx.ds.beam / ejecutor: global / forzar: /function dke:force/deathstrike
stopsound @a hostile dke:deathstrike.laser
stopsound @a hostile dke:fx.ds.beam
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
