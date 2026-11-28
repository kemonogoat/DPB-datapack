# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# Ultimate v97: nuevo ataque de torre t31 CRISTAL LASER (dke:f1/t31, lc_*). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/t31
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: global. Forzar: /function dke:force/cp/a<N> o t<N>
scoreboard players add $tt dke.f1 1
execute unless entity @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] run return run function dke:f1/tower_end
execute if score $tt dke.f1 matches 1 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:fx/cp/t_start
execute if score $ta dke.f1 matches 1 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t1
execute if score $ta dke.f1 matches 2 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t2
execute if score $ta dke.f1 matches 3 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t3
execute if score $ta dke.f1 matches 4 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t4
execute if score $ta dke.f1 matches 7 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t7
execute if score $ta dke.f1 matches 8 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t8
execute if score $ta dke.f1 matches 10 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t10
execute if score $ta dke.f1 matches 12 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t12
execute if score $ta dke.f1 matches 13 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t13
execute if score $ta dke.f1 matches 14 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t14
execute if score $ta dke.f1 matches 15 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t15
execute if score $ta dke.f1 matches 16 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t16
execute if score $ta dke.f1 matches 17 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t17
execute if score $ta dke.f1 matches 18 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t18
execute if score $ta dke.f1 matches 19 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t19
execute if score $ta dke.f1 matches 20 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t20
execute if score $ta dke.f1 matches 21 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t21
execute if score $ta dke.f1 matches 22 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t22
execute if score $ta dke.f1 matches 23 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t23
execute if score $ta dke.f1 matches 24 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t24
execute if score $ta dke.f1 matches 25 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t25
execute if score $ta dke.f1 matches 26 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t26
execute if score $ta dke.f1 matches 27 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t27
execute if score $ta dke.f1 matches 28 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t28
execute if score $ta dke.f1 matches 29 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t29
execute if score $ta dke.f1 matches 30 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t30
execute if score $ta dke.f1 matches 31 as @e[type=minecraft:end_crystal,tag=dke.f1tower,limit=1] at @s run function dke:f1/t31
