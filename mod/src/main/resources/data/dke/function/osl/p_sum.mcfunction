# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v205: invocacion: el disco se abre (t2) mientras baja recto a 0.8 bloques/tick hasta dke.osl.ds; al llegar va a la torre (pilar dke.crystal) mas cercana al jugador, que sera la punta A del triangulo / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute if score $t dke.osl matches 2 run function dke:osl/grow
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:dragon_breath ~ ~0.3 ~ 2 0.2 2 0.02 6 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:reverse_portal ~ ~0.5 ~ 1.5 0.5 1.5 0.05 8 force @a[distance=..128]
execute if score $t dke.osl matches ..2 run return 0
execute as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @s unless entity @e[type=minecraft:marker,tag=dke.osl.ds,distance=..0.8,limit=1] facing entity @e[type=minecraft:marker,tag=dke.osl.ds,limit=1] feet run return run tp @s ^ ^ ^0.8
execute as @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run tp @s @e[type=minecraft:marker,tag=dke.osl.ds,limit=1]
kill @e[type=minecraft:marker,tag=dke.osl.ds]
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:item.mace.smash_ground_heavy hostile @a[distance=..96] ~ ~ ~ 2 0.7
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~-0.5 ~ 2.5 0.2 2.5 0.3 60 force @a[distance=..128]
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.osl.nx
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] at @p[gamemode=!spectator] as @e[type=minecraft:marker,tag=dke.crystal,sort=nearest,limit=1] run tag @s add dke.osl.nx
execute unless entity @e[type=minecraft:marker,tag=dke.osl.nx,limit=1] run return run function dke:osl/vanish
execute as @e[type=minecraft:marker,tag=dke.osl.nx,limit=1] at @s run function dke:osl/aim
function dke:osl/go
