# Ultimate v195: el corte llega al dragon: se rompe el cubo (cube_off), destello y las llaves desaparecen (el marcador sigue para dibujar la X hasta el tick 60) / ejecutor: servidor (pk_seq 45) / forzar: function dke:force/free_dragon
function dke:p1s/cube_off
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:entity.generic.explode master @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.8
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:block.vault.break master @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6
kill @e[type=minecraft:item_display,tag=dke.pk]
dpbvfx shake 1.4 26 fade
