# v307: cohetes de las ballestas (ataque pillagers de t20): solo explotan si IMPACTAN al jugador. Si van a chocar con un bloque o llevan demasiado tiempo en el aire se eliminan SIN explosion (evita las particulas y el lag). Se llama cada tick desde compat/phase_tick
execute as @e[type=minecraft:firework_rocket,tag=!dke.f1fw] at @s if entity @e[type=minecraft:pillager,tag=dke.f1pil,distance=..4,limit=1] run tag @s add dke.f1fw
execute as @e[type=minecraft:firework_rocket,tag=dke.f1fw] at @s run function dke:f1/fw_one
