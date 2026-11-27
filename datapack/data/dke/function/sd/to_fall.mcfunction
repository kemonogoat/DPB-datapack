# Ultimate v133: ahora cae en diagonal. Antes v132: el taladro queda quieto sobre el jugador y empieza a caer recto. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute at @e[type=minecraft:marker,tag=dke.sd.a,limit=1] as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run tp @s ~ ~ ~
kill @e[type=minecraft:marker,tag=dke.sd.a]
scoreboard players set $ph dke.sd 2
scoreboard players set $t dke.sd 0
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.wither.shoot hostile @a[distance=..96] ~ ~ ~ 2 0.5
