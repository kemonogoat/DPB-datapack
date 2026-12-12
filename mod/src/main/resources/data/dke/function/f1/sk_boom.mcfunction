# Ultimate v89: explosion de calavera wither hecha por script (como la vanilla de potencia 1: impacto directo 8 + Wither II 10 s, onda 5 hasta 2,5 bloques; no rompe bloques) con el sonido al 30 % del volumen vanilla. Ejecutor: calavera dke.f1sk (desde f1/sk_hit). Forzar: /function dke:force/wither_burst_dragon o /function dke:force/cp/t2
particle minecraft:explosion ~ ~ ~ 0 0 0 0 1 force @a[distance=..96]
tag @s add dke.f1skb
execute as @a[distance=..64] at @s run function dke:f1/sk_snd
tag @s remove dke.f1skb
execute positioned ~-0.5 ~-0.5 ~-0.5 as @a[gamemode=!spectator,dx=0,dy=0,dz=0] run tag @s add dke.f1skh
execute positioned ^ ^ ^0.9 positioned ~-0.5 ~-0.5 ~-0.5 as @a[gamemode=!spectator,dx=0,dy=0,dz=0] run tag @s add dke.f1skh
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] as @a[tag=dke.f1skh] run damage @s 8 minecraft:wither_skull by @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1]
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] as @a[tag=dke.f1skh] run damage @s 8 minecraft:magic
effect give @a[tag=dke.f1skh] minecraft:wither 10 1
execute as @a[gamemode=!spectator,tag=!dke.f1skh,distance=..2.5] run damage @s 5 minecraft:explosion
tag @a remove dke.f1skh
kill @s
