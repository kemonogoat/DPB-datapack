# fin de un recorrido. $kind 0 = zig-zag -> pausa de 1 s y espiral; $kind 1 = espiral -> pasada siguiente (zig-zag girado 90) o fin. $rd = ciclos zig-zag+espiral hechos
kill @e[type=minecraft:marker,tag=dke.ds.hd]
kill @e[type=minecraft:marker,tag=dke.ds.arm]
stopsound @a hostile dke:deathstrike.laser
execute if score $kind dke.ds matches 0 run return run function dke:ds/to_pause
scoreboard players set $kind dke.ds 0
scoreboard players add $rd dke.ds 1
execute if score $rd dke.ds >= $rmax dke.ds run return run function dke:ds/end
function dke:ds/pass_init
