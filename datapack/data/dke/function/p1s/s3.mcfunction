# Ultimate v160: etapa 3 (380 ticks): 1 aparecen warden (torre este) y wither (torre oeste) | 1-39 flotan | 40 se le saca el fragmento de eco al warden, 50 la estrella al wither | 80 desaparecen | 82-377 espiral larga alrededor del ojo, que sube (82-311) y crece | 358 golpe de la intro | 378 se funden | 380 el ojo se rompe y se abre el gateway (to_s4) / ejecutor: servidor (p1s/tick) / forzar: function dke:p1s/eye_go
scoreboard players add $p1i dke.p1s 1
execute if score $p1i dke.p1s matches 1 run function dke:p1s/mb_spawn
execute if score $p1i dke.p1s matches 1..39 run function dke:p1s/mb_rise
execute if score $p1i dke.p1s matches 40..79 run function dke:p1s/mb_fx
execute if score $p1i dke.p1s matches 40 as @e[type=minecraft:warden,tag=dke.p1wd,limit=1] at @s run function dke:p1s/ex_warden
execute if score $p1i dke.p1s matches 41 as @e[type=minecraft:item_display,tag=dke.p1sh,tag=dke.p1nw] run function dke:p1s/ex_go
execute if score $p1i dke.p1s matches 50 as @e[type=minecraft:wither,tag=dke.p1wt,limit=1] at @s run function dke:p1s/ex_wither
execute if score $p1i dke.p1s matches 51 as @e[type=minecraft:item_display,tag=dke.p1ns,tag=dke.p1nw] run function dke:p1s/ex_go
execute if score $p1i dke.p1s matches 41..81 run function dke:p1s/ex_fx
execute if score $p1i dke.p1s matches 80 run function dke:p1s/mb_gone
execute if score $p1i dke.p1s matches 82 run function dke:p1s/sp_init
execute if score $p1i dke.p1s matches 82..377 run function dke:p1s/sp_step
execute if score $p1i dke.p1s matches 82..311 as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run function dke:p1s/eye_up with storage dke:p1s ey
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run function dke:p1s/eye_fx
execute if score $p1i dke.p1s matches 358 run function dke:p1s/sting
execute if score $p1i dke.p1s matches 378 run function dke:p1s/orb_merge
execute if score $p1i dke.p1s matches 380.. run function dke:p1s/to_s4
