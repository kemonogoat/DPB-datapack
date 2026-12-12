# Ultimate v221: carga de la explosion con destellos y chispas del mod cada 4 ticks; ejecutor: blaze BLAST / forzar: Crystal Raid o Chimera
# v30 BLAST (blaze, crv 3): 503 ticks = recarga 1 (con explosion) + 5 rafagas x 5 cargas + recarga 2 + 5 rafagas x 5 cargas. Ejecutor: el blaze. Contador propio dke.crw (se incrementa al final del tick).
function dke:cr/sh_track
# invulnerable (vida restaurada cada tick, tambien para creativos) en las recargas: 0-110 (hasta 2 ticks tras la explosion) y 251-358
execute if score @s dke.crw matches 0..110 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 251..358 run data modify entity @s Health set value 1000f
# recarga 1 + explosion sin cargar (t=107)
execute if score @s dke.crw matches 0 run function dke:cr/sh_new
execute if score @s dke.crw matches 0 run data modify entity @s Glowing set value 1b
execute if score @s dke.crw matches 0 run data modify entity @s Invulnerable set value 1b
execute if score @s dke.crw matches 0 run playsound dke:cr.blast_charging hostile @a[distance=..80] ~ ~ ~ 2 1
scoreboard players operation $blk dke.cr = @s dke.crw
scoreboard players operation $blk dke.cr %= $4 dke.cr
execute if score @s dke.crw matches 80..106 if score $blk dke.cr matches 0 run function dke:dv/c {c:"flash ~ ~0.9 ~ ff7a1a 3.5 6"}
execute if score @s dke.crw matches 80..106 if score $blk dke.cr matches 0 run function dke:dv/c {c:"sparks ~ ~0.9 ~ ffa020 4 0.2 10"}
execute if score @s dke.crw matches 107 run function dke:cr/bl_boom
execute if score @s dke.crw matches 108 run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 110 run data modify entity @s Invulnerable set value 0b
# recarga 2 (sin explosion)
execute if score @s dke.crw matches 251 run data modify entity @s Glowing set value 1b
execute if score @s dke.crw matches 251 run data modify entity @s Invulnerable set value 1b
execute if score @s dke.crw matches 251 run playsound dke:cr.blast_charging hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 359 run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 359 run data modify entity @s Invulnerable set value 0b
# rafagas
execute if score @s dke.crw matches 108 run playsound dke:cr.blast_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 108 run function dke:cr/bl_shot
execute if score @s dke.crw matches 111 run function dke:cr/bl_shot
execute if score @s dke.crw matches 113 run function dke:cr/bl_shot
execute if score @s dke.crw matches 116 run function dke:cr/bl_shot
execute if score @s dke.crw matches 118 run function dke:cr/bl_shot
execute if score @s dke.crw matches 136 run playsound dke:cr.blast_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 136 run function dke:cr/bl_shot
execute if score @s dke.crw matches 139 run function dke:cr/bl_shot
execute if score @s dke.crw matches 142 run function dke:cr/bl_shot
execute if score @s dke.crw matches 145 run function dke:cr/bl_shot
execute if score @s dke.crw matches 147 run function dke:cr/bl_shot
execute if score @s dke.crw matches 165 run playsound dke:cr.blast_shot_3 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 165 run function dke:cr/bl_shot
execute if score @s dke.crw matches 168 run function dke:cr/bl_shot
execute if score @s dke.crw matches 170 run function dke:cr/bl_shot
execute if score @s dke.crw matches 173 run function dke:cr/bl_shot
execute if score @s dke.crw matches 176 run function dke:cr/bl_shot
execute if score @s dke.crw matches 194 run playsound dke:cr.blast_shot_4 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 194 run function dke:cr/bl_shot
execute if score @s dke.crw matches 197 run function dke:cr/bl_shot
execute if score @s dke.crw matches 200 run function dke:cr/bl_shot
execute if score @s dke.crw matches 203 run function dke:cr/bl_shot
execute if score @s dke.crw matches 205 run function dke:cr/bl_shot
execute if score @s dke.crw matches 222 run playsound dke:cr.blast_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 222 run function dke:cr/bl_shot
execute if score @s dke.crw matches 225 run function dke:cr/bl_shot
execute if score @s dke.crw matches 227 run function dke:cr/bl_shot
execute if score @s dke.crw matches 230 run function dke:cr/bl_shot
execute if score @s dke.crw matches 232 run function dke:cr/bl_shot
execute if score @s dke.crw matches 359 run playsound dke:cr.blast_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 359 run function dke:cr/bl_shot
execute if score @s dke.crw matches 362 run function dke:cr/bl_shot
execute if score @s dke.crw matches 364 run function dke:cr/bl_shot
execute if score @s dke.crw matches 367 run function dke:cr/bl_shot
execute if score @s dke.crw matches 369 run function dke:cr/bl_shot
execute if score @s dke.crw matches 387 run playsound dke:cr.blast_shot_2 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 387 run function dke:cr/bl_shot
execute if score @s dke.crw matches 390 run function dke:cr/bl_shot
execute if score @s dke.crw matches 393 run function dke:cr/bl_shot
execute if score @s dke.crw matches 396 run function dke:cr/bl_shot
execute if score @s dke.crw matches 398 run function dke:cr/bl_shot
execute if score @s dke.crw matches 416 run playsound dke:cr.blast_shot_3 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 416 run function dke:cr/bl_shot
execute if score @s dke.crw matches 419 run function dke:cr/bl_shot
execute if score @s dke.crw matches 421 run function dke:cr/bl_shot
execute if score @s dke.crw matches 424 run function dke:cr/bl_shot
execute if score @s dke.crw matches 427 run function dke:cr/bl_shot
execute if score @s dke.crw matches 445 run playsound dke:cr.blast_shot_4 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 445 run function dke:cr/bl_shot
execute if score @s dke.crw matches 448 run function dke:cr/bl_shot
execute if score @s dke.crw matches 451 run function dke:cr/bl_shot
execute if score @s dke.crw matches 454 run function dke:cr/bl_shot
execute if score @s dke.crw matches 456 run function dke:cr/bl_shot
execute if score @s dke.crw matches 473 run playsound dke:cr.blast_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crw matches 473 run function dke:cr/bl_shot
execute if score @s dke.crw matches 476 run function dke:cr/bl_shot
execute if score @s dke.crw matches 478 run function dke:cr/bl_shot
execute if score @s dke.crw matches 481 run function dke:cr/bl_shot
execute if score @s dke.crw matches 483 run function dke:cr/bl_shot
scoreboard players add @s dke.crw 1
execute store result score @s dke.crh run data get entity @s Health 1
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_hit
execute if score @s dke.crw matches 503.. run function dke:cr/bl_end
