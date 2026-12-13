# Ultimate v195: empieza el corte de las llaves (dragon a 512 HP): el marcador mira al jugador mas cercano y las llaves vuelan en 18 ticks arriba a los lados del dragon (naranja a la izquierda, celeste a la derecha, como capturas/keys.png) / ejecutor: dragon (p1s/free) / forzar: function dke:force/free_dragon
scoreboard players set $pks dke.p1s 1
scoreboard players set $pkt dke.p1s 0
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s facing entity @p[predicate=dke:dragon_lair] feet run tp @s ~ ~ ~ ~ 0
data merge entity @e[type=minecraft:item_display,tag=dke.pk1,limit=1] {teleport_duration:21}
data merge entity @e[type=minecraft:item_display,tag=dke.pk2,limit=1] {teleport_duration:21}
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run tp @e[type=minecraft:item_display,tag=dke.pk1,limit=1] ^-8 ^7 ^
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run tp @e[type=minecraft:item_display,tag=dke.pk2,limit=1] ^8 ^7 ^
# DPB mod 1.0.43: 15 % mas lenta (vuelo 21 ticks, fx prison 109) / ejecutor: dragon (p1s/free) / forzar: function dke:force/free_dragon
# DPB mod 1.0.17: liberacion de la Chaos Prison dibujada por el mod (fx prison: carga de las llaves, dos tajos en X y la jaula que revienta), sin particulas y con los mismos tiempos
execute as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run dpbvfx fx prison ~ ~ ~ ^ ^ ^1 b04cff 1 109
