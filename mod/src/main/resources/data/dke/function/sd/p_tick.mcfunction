# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v132: vuelo del bloque lanzado (parabola); 5 de dano al tocar a un jugador; se rompe al caer. Ejecutor: block_display dke.sd.p. Forzar: /function dke:force/soul_drill
scoreboard players add @s dke.sd 1
execute if score @s dke.sd matches 60.. run return run kill @s
execute if score @s dke.sd matches 1 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.7 ^0.22
execute if score @s dke.sd matches 1 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.7 ^0.34
execute if score @s dke.sd matches 1 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.7 ^0.46
execute if score @s dke.sd matches 2 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.64 ^0.22
execute if score @s dke.sd matches 2 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.64 ^0.34
execute if score @s dke.sd matches 2 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.64 ^0.46
execute if score @s dke.sd matches 3 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.58 ^0.22
execute if score @s dke.sd matches 3 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.58 ^0.34
execute if score @s dke.sd matches 3 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.58 ^0.46
execute if score @s dke.sd matches 4 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.52 ^0.22
execute if score @s dke.sd matches 4 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.52 ^0.34
execute if score @s dke.sd matches 4 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.52 ^0.46
execute if score @s dke.sd matches 5 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.46 ^0.22
execute if score @s dke.sd matches 5 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.46 ^0.34
execute if score @s dke.sd matches 5 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.46 ^0.46
execute if score @s dke.sd matches 6 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.4 ^0.22
execute if score @s dke.sd matches 6 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.4 ^0.34
execute if score @s dke.sd matches 6 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.4 ^0.46
execute if score @s dke.sd matches 7 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.34 ^0.22
execute if score @s dke.sd matches 7 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.34 ^0.34
execute if score @s dke.sd matches 7 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.34 ^0.46
execute if score @s dke.sd matches 8 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.28 ^0.22
execute if score @s dke.sd matches 8 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.28 ^0.34
execute if score @s dke.sd matches 8 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.28 ^0.46
execute if score @s dke.sd matches 9 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.22 ^0.22
execute if score @s dke.sd matches 9 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.22 ^0.34
execute if score @s dke.sd matches 9 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.22 ^0.46
execute if score @s dke.sd matches 10 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.16 ^0.22
execute if score @s dke.sd matches 10 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.16 ^0.34
execute if score @s dke.sd matches 10 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.16 ^0.46
execute if score @s dke.sd matches 11 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.1 ^0.22
execute if score @s dke.sd matches 11 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.1 ^0.34
execute if score @s dke.sd matches 11 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.1 ^0.46
execute if score @s dke.sd matches 12 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^0.04 ^0.22
execute if score @s dke.sd matches 12 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^0.04 ^0.34
execute if score @s dke.sd matches 12 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^0.04 ^0.46
execute if score @s dke.sd matches 13 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.02 ^0.22
execute if score @s dke.sd matches 13 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.02 ^0.34
execute if score @s dke.sd matches 13 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.02 ^0.46
execute if score @s dke.sd matches 14 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.08 ^0.22
execute if score @s dke.sd matches 14 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.08 ^0.34
execute if score @s dke.sd matches 14 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.08 ^0.46
execute if score @s dke.sd matches 15 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.14 ^0.22
execute if score @s dke.sd matches 15 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.14 ^0.34
execute if score @s dke.sd matches 15 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.14 ^0.46
execute if score @s dke.sd matches 16 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.2 ^0.22
execute if score @s dke.sd matches 16 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.2 ^0.34
execute if score @s dke.sd matches 16 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.2 ^0.46
execute if score @s dke.sd matches 17 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.26 ^0.22
execute if score @s dke.sd matches 17 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.26 ^0.34
execute if score @s dke.sd matches 17 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.26 ^0.46
execute if score @s dke.sd matches 18 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.32 ^0.22
execute if score @s dke.sd matches 18 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.32 ^0.34
execute if score @s dke.sd matches 18 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.32 ^0.46
execute if score @s dke.sd matches 19 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.38 ^0.22
execute if score @s dke.sd matches 19 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.38 ^0.34
execute if score @s dke.sd matches 19 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.38 ^0.46
execute if score @s dke.sd matches 20 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.44 ^0.22
execute if score @s dke.sd matches 20 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.44 ^0.34
execute if score @s dke.sd matches 20 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.44 ^0.46
execute if score @s dke.sd matches 21 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.5 ^0.22
execute if score @s dke.sd matches 21 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.5 ^0.34
execute if score @s dke.sd matches 21 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.5 ^0.46
execute if score @s dke.sd matches 22 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.56 ^0.22
execute if score @s dke.sd matches 22 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.56 ^0.34
execute if score @s dke.sd matches 22 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.56 ^0.46
execute if score @s dke.sd matches 23 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.62 ^0.22
execute if score @s dke.sd matches 23 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.62 ^0.34
execute if score @s dke.sd matches 23 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.62 ^0.46
execute if score @s dke.sd matches 24 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.68 ^0.22
execute if score @s dke.sd matches 24 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.68 ^0.34
execute if score @s dke.sd matches 24 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.68 ^0.46
execute if score @s dke.sd matches 25 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.74 ^0.22
execute if score @s dke.sd matches 25 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.74 ^0.34
execute if score @s dke.sd matches 25 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.74 ^0.46
execute if score @s dke.sd matches 26 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.8 ^0.22
execute if score @s dke.sd matches 26 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.8 ^0.34
execute if score @s dke.sd matches 26 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.8 ^0.46
execute if score @s dke.sd matches 27 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.86 ^0.22
execute if score @s dke.sd matches 27 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.86 ^0.34
execute if score @s dke.sd matches 27 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.86 ^0.46
execute if score @s dke.sd matches 28 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.92 ^0.22
execute if score @s dke.sd matches 28 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.92 ^0.34
execute if score @s dke.sd matches 28 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.92 ^0.46
execute if score @s dke.sd matches 29 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-0.98 ^0.22
execute if score @s dke.sd matches 29 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-0.98 ^0.34
execute if score @s dke.sd matches 29 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-0.98 ^0.46
execute if score @s dke.sd matches 30 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.04 ^0.22
execute if score @s dke.sd matches 30 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.04 ^0.34
execute if score @s dke.sd matches 30 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.04 ^0.46
execute if score @s dke.sd matches 31 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.1 ^0.22
execute if score @s dke.sd matches 31 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.1 ^0.34
execute if score @s dke.sd matches 31 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.1 ^0.46
execute if score @s dke.sd matches 32 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.16 ^0.22
execute if score @s dke.sd matches 32 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.16 ^0.34
execute if score @s dke.sd matches 32 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.16 ^0.46
execute if score @s dke.sd matches 33 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.2 ^0.22
execute if score @s dke.sd matches 33 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.2 ^0.34
execute if score @s dke.sd matches 33 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.2 ^0.46
execute if score @s dke.sd matches 34 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.2 ^0.22
execute if score @s dke.sd matches 34 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.2 ^0.34
execute if score @s dke.sd matches 34 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.2 ^0.46
execute if score @s dke.sd matches 35 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.2 ^0.22
execute if score @s dke.sd matches 35 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.2 ^0.34
execute if score @s dke.sd matches 35 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.2 ^0.46
execute if score @s dke.sd matches 36 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.2 ^0.22
execute if score @s dke.sd matches 36 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.2 ^0.34
execute if score @s dke.sd matches 36 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.2 ^0.46
execute if score @s dke.sd matches 37 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.2 ^0.22
execute if score @s dke.sd matches 37 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.2 ^0.34
execute if score @s dke.sd matches 37 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.2 ^0.46
execute if score @s dke.sd matches 38 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.2 ^0.22
execute if score @s dke.sd matches 38 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.2 ^0.34
execute if score @s dke.sd matches 38 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.2 ^0.46
execute if score @s dke.sd matches 39 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.2 ^0.22
execute if score @s dke.sd matches 39 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.2 ^0.34
execute if score @s dke.sd matches 39 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.2 ^0.46
execute if score @s dke.sd matches 40 if entity @s[tag=dke.sd.s1] rotated ~ 0 run tp @s ^ ^-1.2 ^0.22
execute if score @s dke.sd matches 40 if entity @s[tag=dke.sd.s2] rotated ~ 0 run tp @s ^ ^-1.2 ^0.34
execute if score @s dke.sd matches 40 if entity @s[tag=dke.sd.s3] rotated ~ 0 run tp @s ^ ^-1.2 ^0.46
execute if score @s dke.sd matches 41.. run tp @s ~ ~-1.2 ~
# Ultimate v135: gira en el aire (6 fotogramas cada 3 ticks, en bucle) y deja estela de humo. Forzar: /function dke:force/soul_drill
scoreboard players operation $pm dke.sd = @s dke.sd
scoreboard players operation $pm dke.sd %= $18 dke.sd
execute if score $pm dke.sd matches 1 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.300f,-0.300f,-0.300f],left_rotation:[0.0000f,0.0000f,0.0000f,1.0000f]}}
execute if score $pm dke.sd matches 4 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.484f,-0.116f,-0.150f],left_rotation:[0.3536f,0.3536f,0.0000f,0.8660f]}}
execute if score $pm dke.sd matches 7 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.484f,-0.116f,0.150f],left_rotation:[0.6124f,0.6124f,0.0000f,0.5000f]}}
execute if score $pm dke.sd matches 10 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.300f,-0.300f,0.300f],left_rotation:[0.7071f,0.7071f,0.0000f,0.0000f]}}
execute if score $pm dke.sd matches 13 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.116f,-0.484f,0.150f],left_rotation:[0.6124f,0.6124f,0.0000f,-0.5000f]}}
execute if score $pm dke.sd matches 16 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.116f,-0.484f,-0.150f],left_rotation:[0.3536f,0.3536f,0.0000f,-0.8660f]}}
dpbvfx puff smoke ~ ~ ~ 0.05 0.05 0.05 0 1 1.2 2A2A2A
dpbvfx puff smoke ~ ~ ~ 0.1 0.1 0.1 0.01 2 0.6 3A3A3A
execute as @a[distance=..1.1,gamemode=!spectator] run damage @s 5 minecraft:falling_block
execute if entity @a[distance=..1.1,gamemode=!spectator,limit=1] run return run function dke:sd/p_break
execute if score @s dke.sd matches 4.. unless block ~ ~-0.3 ~ #minecraft:air run return run function dke:sd/p_break
execute if entity @s[y=-64,dy=64] run kill @s
