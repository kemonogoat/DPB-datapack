# Ultimate v195: LLAVES DE LA PRISION: mientras existe el cubo de Chaos Prison las 2 llaves orbitan al dragon dentro (radio 7, 4 grados/tick, una arriba y otra abajo, enfrentadas) dejando estela de su color; al liberarse va el corte (pk_seq) / ejecutor: servidor (compat/phase_tick, nunca se pausa) / forzar: entrar a Chaos Prison; corte: function dke:force/free_dragon
execute if score $pks dke.p1s matches 1 run return run function dke:p1s/pk_seq
execute if entity @e[type=minecraft:marker,tag=dke.pkm,limit=1] unless entity @e[type=minecraft:marker,tag=dke.p1cube,limit=1] run return run function dke:p1s/pk_kill
execute unless entity @e[type=minecraft:marker,tag=dke.p1cube,limit=1] run return 0
execute unless entity @e[type=minecraft:marker,tag=dke.pkm,limit=1] as @e[type=minecraft:marker,tag=dke.p1cube,limit=1] at @s run function dke:p1s/pk_spawn
execute as @e[type=minecraft:marker,tag=dke.pkm] at @s run tp @s ~ ~ ~ ~4 0
execute as @e[type=minecraft:marker,tag=dke.pkm] at @e[type=minecraft:marker,tag=dke.p1cube,limit=1] run tp @s ~ ~-1 ~
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run tp @e[type=minecraft:item_display,tag=dke.pk1,limit=1] ^ ^1.5 ^7
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s rotated ~180 0 run tp @e[type=minecraft:item_display,tag=dke.pk2,limit=1] ^ ^-1.5 ^7
execute at @e[type=minecraft:item_display,tag=dke.pk1,limit=1] run particle minecraft:dust{color:[1.0,0.62,0.22],scale:1.2} ~ ~ ~ 0.15 0.15 0.15 0 3 force @a[distance=..150]
execute at @e[type=minecraft:item_display,tag=dke.pk2,limit=1] run particle minecraft:dust{color:[0.33,0.93,1.0],scale:1.2} ~ ~ ~ 0.15 0.15 0.15 0 3 force @a[distance=..150]
