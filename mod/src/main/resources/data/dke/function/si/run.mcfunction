# DPB mod 1.0.10: -28 a 41 dos dragones de luz; 0 musica parte 1; 42 huevo con luz debajo; 178 caen 2 esferas, 214 lo orbitan; 230 alas de plumas; 276 climax (pico de la musica); 341 explosion y techo de cristal, que se rompe en 356; sonidos por capas en si/snd / ejecutor: servidor (si/tick) / forzar: function dke:force/summon_intro
# Ultimate v188 (huevo = block_display): cada tick de la animacion ($t): -28 a 41 dragones | 42 ojo del vacio con circulo arcano (DPB mod 1.0.2d) | 230 alas de luz (si/wings; DPB mod 1.0.2g: 1,5 s antes y suben mas despacio, el final sigue igual) | 327 parte 2, sube | 341 explosion | 549 dragon y cristales (en el fade out de la parte 2) | 573 raid + tema 1-3 (v184). Golpear o disparar al ojo (42-340) lo salta / ejecutor: servidor (si/tick) / forzar: function dke:force/summon_intro
execute if entity @e[type=minecraft:ender_dragon,limit=1] run return run function dke:si/abort
execute if score $t dke.si matches -28 run function dke:si/dragons
execute if score $t dke.si matches 0 as @a[predicate=dke:music_zone] at @s run playsound dke:music.si_p1 music @s ~ ~ ~ 1 1 1
execute if score $t dke.si matches 42 run function dke:si/eye_on
execute if score $t dke.si matches 43..326 as @e[type=minecraft:block_display,tag=dke.si.e] at @s run function dke:si/e_mv {d:0.085}
execute if score $t dke.si matches 276 run function dke:si/wing_fx
execute if score $t dke.si matches ..372 run function dke:si/snd
execute if score $t dke.si matches 327 run function dke:si/p2
execute if score $t dke.si matches 327..340 run function dke:si/up_mv
# DPB mod 1.0.4: la animacion ya no se salta golpeando o disparando al huevo (se saltaba sola con cualquier flecha cerca) / forzar: function dke:si/skip
execute unless score $si dke.si matches 1 run return 0
execute if score $t dke.si matches 230 run function dke:si/wings
execute if score $t dke.si matches 341 run function dke:si/boom
execute if score $t dke.si matches 341..372 run function dke:si/sw
execute if score $t dke.si matches 342..440 run function dke:si/after
execute if score $t dke.si matches 525..548 as @e[type=minecraft:marker,tag=dke.si.c,limit=1] at @s run particle minecraft:reverse_portal ~ ~2 ~ 1.5 3 1.5 0.6 25 force
execute if score $t dke.si matches 549.. run return run function dke:si/finish
scoreboard players add $t dke.si 1
