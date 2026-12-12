# acaba el sonido de la intro: todo se reanuda
scoreboard players set $pz dke.compat 0
execute as @e[tag=dke.pz_ai] run data merge entity @s {NoAI:0b}
tag @e[tag=dke.pz_ai] remove dke.pz_ai
execute as @e[tag=dke.pz_g] run data merge entity @s {NoGravity:0b}
tag @e[tag=dke.pz_g] remove dke.pz_g
