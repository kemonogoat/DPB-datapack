# Ultimate v188 (huevo = block_display): cada tick de la animacion ($t): 0-41 espiral | 42 ojo | 42-259 bloom | 260-275 bloom -> dragon | 276-287 alas | 288-326 aleteo | 327 parte 2, sube | 341 explosion | 549 dragon y cristales (en el fade out de la parte 2) | 573 raid + tema 1-3 (v184). Golpear o disparar al ojo (42-340) lo salta / ejecutor: servidor (si/tick) / forzar: function dke:force/summon_intro
execute if entity @e[type=minecraft:ender_dragon,limit=1] run return run function dke:si/abort
execute if score $t dke.si matches ..41 store result storage dke:si t int 1 run scoreboard players get $t dke.si
execute if score $t dke.si matches ..41 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run function dke:si/sp_go with storage dke:si
execute if score $t dke.si matches 42 run function dke:si/eye_on
execute if score $t dke.si matches 43..326 as @e[type=minecraft:block_display,tag=dke.si.e] at @s run function dke:si/e_mv {d:0.085}
execute if score $t dke.si matches 278 run function dke:si/wing_fx
execute if score $t dke.si matches 327 run function dke:si/p2
execute if score $t dke.si matches 327..340 run function dke:si/up_mv
execute if score $t dke.si matches 42..340 run function dke:si/hit_chk
execute unless score $si dke.si matches 1 run return 0
execute if score $t dke.si matches 42..340 run function dke:si/draw
execute if score $t dke.si matches 341 run function dke:si/boom
execute if score $t dke.si matches 341..372 run function dke:si/sw
execute if score $t dke.si matches 342..440 run function dke:si/after
execute if score $t dke.si matches 525..548 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run particle minecraft:reverse_portal ~ ~2 ~ 1.5 3 1.5 0.6 25 force
execute if score $t dke.si matches 549.. run return run function dke:si/finish
scoreboard players add $t dke.si 1
