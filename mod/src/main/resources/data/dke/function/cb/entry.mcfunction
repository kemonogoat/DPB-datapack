# ejecutor: global, st=2. $t = tick de la animacion de entrada = INTRO de Chimera (426 ticks = 21,29 s; si un jugador dana al blaze se salta)
execute if score $t dke.cb matches 1 run title @a[predicate=dke:dragon_lair] times 10 50 20
execute if score $t dke.cb matches 1 run title @a[predicate=dke:dragon_lair] title {"text":"CHIMERA BLAZE","color":"red","bold":true}
execute if score $t dke.cb matches 1 run title @a[predicate=dke:dragon_lair] subtitle {"text":"The towers awaken...","color":"gold"}
execute if score $t dke.cb matches 1 as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.6 0.6
execute if score $t dke.cb matches 20 run function dke:cb/ep_0
execute if score $t dke.cb matches 23 run function dke:cb/ep_1
execute if score $t dke.cb matches 26 run function dke:cb/ep_2
execute if score $t dke.cb matches 29 run function dke:cb/ep_3
execute if score $t dke.cb matches 32 run function dke:cb/ep_4
execute if score $t dke.cb matches 35 run function dke:cb/ep_5
execute if score $t dke.cb matches 38 run function dke:cb/ep_6
execute if score $t dke.cb matches 41 run function dke:cb/ep_7
execute if score $t dke.cb matches 44 run function dke:cb/ep_8
execute if score $t dke.cb matches 47 run function dke:cb/ep_9
execute if score $ph dke.cb matches 0 if score $t dke.cb matches 60.. if score $arr dke.cb matches 10.. run function dke:cb/entry_boom
execute if score $ph dke.cb matches 0 if score $t dke.cb matches 200.. run function dke:cb/entry_boom
execute if score $ph dke.cb matches 1 run function dke:cb/entry_ph1
scoreboard players add $t dke.cb 1
