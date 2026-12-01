# Ultimate v172: RIO: macro m: empieza a dibujar el rio guardado (m 1 agua, m 2 lo quita: vuelve a end stone) en pasos de 0,5 bloques, 25 por tick (isl/run -> rv_tick) / ejecutor: servidor / forzar: function dke:isl/rv_start {m:1}
$scoreboard players set $rvm dke.isl $(m)
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.rvc]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.rvh]
function dke:isl/rv_sum with storage dke:isl rv
execute in minecraft:the_end run summon minecraft:marker 0 64 0 {Tags:["dke.isl.rvh"]}
execute in minecraft:the_end run forceload add -144 -144 -1 143
execute in minecraft:the_end run forceload add 0 -144 143 143
scoreboard players set $rvs dke.isl 0
scoreboard players set $rvw dke.isl 5
scoreboard players set #hp dke.isl -999
scoreboard players set $rv dke.isl 1
