# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# v43 BREEZE GUARDIAN (breeze, crv 5, glow blanco, sonidos de guardian): 600 ticks (30 s). 0-59 invulnerable (3 s). Desde 60: ciclos de 200 ticks; en cada uno marca al jugador objetivo cada 10 ticks durante 100 ticks (linea de particulas blancas, +1 carga = +2 hp). Sin linea de vision (bloque en medio) la carga vuelve a 0. A 10 cargas (20 hp) dispara el laser y la carga se reinicia; descanso de 100 ticks. A los 600 ticks, si el jugador tiene >= 5 cargas dispara con el dano acumulado; si no, desaparece sin disparar.
function dke:cr/sh_track
execute if score @s dke.crw matches 0..59 run data modify entity @s Health set value 1000f
execute if score @s dke.crw matches 0 run function dke:cr/sh_new
execute if score @s dke.crw matches 0 run data modify entity @s Glowing set value 1b
execute if score @s dke.crw matches 0 run dpbhook dset invul 1
execute if score @s dke.crw matches 0 run playsound minecraft:entity.guardian.ambient hostile @a[distance=..80] ~ ~ ~ 2 0.8
execute if score @s dke.crw matches 60 run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 60 run dpbhook dset invul 0
execute if score @s dke.crw matches 60..599 run function dke:cr/bg_cyc
execute if score @s dke.crw matches 600 run function dke:cr/bg_final
scoreboard players add @s dke.crw 1
execute store result score @s dke.crh run dpbhook dget health 1
execute if score @s dke.crh matches ..999 run return run function dke:cr/sh_hit
execute if score @s dke.crw matches 602.. run function dke:cr/bg_end
# v59: explosion de creeper cargado al acabar la primera recarga
execute if score @s dke.crw matches 59 run function dke:cr/boom
