# intro con Chimera ya aparecida: recibe cargas de las torres, cae lento (0,041/tick), si un jugador la dana se salta la intro
function dke:cb/imm
execute if score $skip dke.cb matches 1 run return run function dke:cb/entry_end
scoreboard players operation $q dke.cb = $t dke.cb
scoreboard players operation $q dke.cb %= $c5 dke.cb
execute if score $q dke.cb matches 0 if score $t dke.cb matches ..405 run function dke:cb/ep_rnd
execute as @e[type=minecraft:blaze,tag=dke.cb.boss] at @s run function dke:cb/entry_fall
execute if score $t dke.cb matches 426.. run function dke:cb/entry_end
