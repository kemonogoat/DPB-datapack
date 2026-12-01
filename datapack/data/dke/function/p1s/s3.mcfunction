# Ultimate v179: etapa 3 (380 ticks): 1 las reliquias de la raid caen del cielo (rl_fall, sin warden ni wither) | 1-81 estela | 82-377 espiral alrededor del ojo, que sube | 358 sting | 378 se funden | 380 gateway (to_s4) / ejecutor: servidor (p1s/tick) / forzar: function dke:p1s/eye_go (con el ojo esperando)
scoreboard players add $p1i dke.p1s 1
execute if score $p1i dke.p1s matches 1 run function dke:p1s/rl_fall
execute if score $p1i dke.p1s matches 1..81 run function dke:p1s/rl_fx
execute if score $p1i dke.p1s matches 82 run function dke:p1s/sp_init
execute if score $p1i dke.p1s matches 82..377 run function dke:p1s/sp_step
execute if score $p1i dke.p1s matches 82..311 as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run function dke:p1s/eye_up with storage dke:p1s ey
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run function dke:p1s/eye_fx
execute if score $p1i dke.p1s matches 358 run function dke:p1s/sting
execute if score $p1i dke.p1s matches 378 run function dke:p1s/orb_merge
execute if score $p1i dke.p1s matches 380.. run function dke:p1s/to_s4
