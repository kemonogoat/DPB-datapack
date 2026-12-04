# Ultimate v195: el corte llega al dragon: se rompe el cubo (cube_off), destello y las llaves desaparecen (el marcador sigue para dibujar la X hasta el tick 60) / ejecutor: servidor (pk_seq 45) / forzar: function dke:force/free_dragon
function dke:p1s/cube_off
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 3 force @a[distance=..200]
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run particle minecraft:sweep_attack ~ ~ ~ 3 3 3 0 12 force @a[distance=..200]
execute at @e[type=minecraft:item_display,tag=dke.pk,limit=2] run particle minecraft:end_rod ~ ~ ~ 0.5 0.5 0.5 0.3 30 force @a[distance=..200]
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:entity.generic.explode master @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.8
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:block.vault.break master @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6
kill @e[type=minecraft:item_display,tag=dke.pk]
