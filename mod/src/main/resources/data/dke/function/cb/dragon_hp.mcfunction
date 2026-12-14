# ejecutor: dragon
execute store result score $dh dke.cb run data get entity @s Health 10
execute store result score $dm dke.cb run attribute @s minecraft:generic.max_health get 10
scoreboard players operation $d25 dke.cb = $dm dke.cb
scoreboard players operation $d25 dke.cb /= $c4 dke.cb
scoreboard players operation $d50 dke.cb = $dm dke.cb
scoreboard players operation $d50 dke.cb /= $c2 dke.cb
execute if score $pause dke.cb matches 0 if score $dh dke.cb <= $d25 dke.cb run function dke:cb/pause_start
