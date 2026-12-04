# Ultimate v140: + esperas entre las partes de la cadena (qte/stage_tick). Ultimate v139: tick de la espada de prueba (corre aunque el datapack este apagado, desde dke:gate/tick): caida, clic, temblor, esperas. Ejecutor: servidor. Forzar: /function dke:qte/test_sword
execute as @e[type=minecraft:item_display,tag=dke.qs.f,limit=1] at @s run function dke:qte/sword_fall
execute as @e[type=minecraft:interaction,tag=dke.qs.i] if data entity @s interaction run function dke:qte/sword_click
execute if score $w dke.qs matches 1.. as @e[type=minecraft:item_display,tag=dke.qs,limit=1] run function dke:qte/sword_wobble
scoreboard players remove @a[scores={dke.qscd=1..}] dke.qscd 1
tag @a[tag=dke.qs.p,scores={dke.qscd=0}] remove dke.qs.p
execute as @a[scores={dke.qst=1..}] at @s run function dke:qte/stage_tick
