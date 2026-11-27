# Tras el rayo (tick 206) mueren al instante
execute as @e[type=minecraft:warden,tag=dke.intromob] at @s run particle minecraft:poof ~ ~1 ~ 0.6 1 0.6 0.05 40 force
execute as @e[type=minecraft:wither,tag=dke.intromob] at @s run particle minecraft:poof ~ ~1.5 ~ 0.6 1 0.6 0.05 40 force
kill @e[type=minecraft:warden,tag=dke.intromob]
kill @e[type=minecraft:wither,tag=dke.intromob]
