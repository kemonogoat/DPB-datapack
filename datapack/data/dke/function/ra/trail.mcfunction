# Ultimate v120: estela de cristal: un marcador avanza 3 bloques por tick del dragon a la zona, con dust lila y destellos. Ejecutor: marcador dke.ra.tr. Forzar: /function dke:force/rain_amethyst
scoreboard players operation $rid dke.ra = @s dke.rai
tag @s add dke.ra.me
execute as @e[type=minecraft:marker,tag=dke.ra.c] if score @s dke.rai = $rid dke.ra at @s run tag @s add dke.ra.dst
execute at @s if entity @e[type=minecraft:marker,tag=dke.ra.dst,distance=..3.2,limit=1] run tag @s add dke.ra.done
execute at @s unless entity @s[tag=dke.ra.done] facing entity @e[type=minecraft:marker,tag=dke.ra.dst,limit=1] feet run tp @s ^ ^ ^3
tag @e[type=minecraft:marker,tag=dke.ra.dst] remove dke.ra.dst
tag @s remove dke.ra.me
execute at @s run particle minecraft:dust{color:[0.75,0.35,1.0],scale:1.8} ~ ~ ~ 0.2 0.2 0.2 0 4 force @a[distance=..160]
execute at @s run particle minecraft:end_rod ~ ~ ~ 0.3 0.3 0.3 0.02 1 force @a[distance=..160]
execute at @s run particle minecraft:wax_off ~ ~ ~ 0.4 0.4 0.4 0.5 2 force @a[distance=..160]
execute if entity @s[tag=dke.ra.done] run kill @s
