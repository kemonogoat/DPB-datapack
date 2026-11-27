# Ultimate v133: particulas en cada bloque real. Antes v132: termina SOUL DRILL (fin de los 20 s, o desde fuera: futuro QTE). La piramide se deshace y el suelo vuelve a end stone en 6-8 s. Ejecutor: cualquiera. Forzar el fin: /function dke:sd/stop
execute as @e[type=minecraft:block_display,tag=dke.sd.b] at @s run particle minecraft:block{block_state:"minecraft:obsidian"} ~ ~ ~ 0.6 0.6 0.6 0 8 force @a[distance=..96]
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:soul_fire_flame ~ ~-3 ~ 1.5 2 1.5 0.05 40 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:block.glass.break hostile @a[distance=..96] ~ ~ ~ 2 0.5
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.generic.explode hostile @a[distance=..96] ~ ~ ~ 1.5 0.8
execute as @e[type=minecraft:marker,tag=dke.sd.fb,tag=!dke.sd.e] store result score @s dke.sd run random value 120..160
tag @e[type=minecraft:marker,tag=dke.sd.fb] add dke.sd.e
kill @e[type=minecraft:block_display,tag=dke.sd.b]
kill @e[type=minecraft:marker,tag=dke.sd.c]
kill @e[type=minecraft:marker,tag=dke.sd.a]
kill @e[type=minecraft:marker,tag=dke.sd.g]
kill @e[type=minecraft:marker,tag=dke.sd.k]
kill @e[type=minecraft:marker,tag=dke.sd.pt]
execute as @e[type=minecraft:ender_dragon,tag=dke.sd.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.sd.mark] remove dke.sd.mark
tag @a remove dke.sd.t
scoreboard players set $act dke.sd 0
scoreboard players set $ph dke.sd 0
scoreboard players set $t dke.sd 0
