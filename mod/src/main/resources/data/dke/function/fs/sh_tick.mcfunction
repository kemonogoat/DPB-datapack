# DPB mod 1.0.69: parte de FURIOUS SHOT (Prime)
# ejecutor: shulker de FURIOUS SHOT, en su posicion. dke.crw = ticks de vida, dke.crt = indice (0,1,2) -> retraso de 10 ticks (0,5 s) por indice, dke.crv = variante (0 fuego, 1 hielo). Invulnerable (vida restaurada para creativo).
# $fx = ticks de vida - retraso. FUEGO: marca hasta fx 16, 1 disparo en fx 20, desaparece en fx 40. HIELO (v287, como el breeze de Crystal Raid): marca hasta fx 16, rafaga de 3 balas en fx 20, 30 y 40 con 0,4 s de rastreo tras cada bala (21-28 y 31-38), desaparece en fx 60.
data modify entity @s Health set value 1000f
scoreboard players add @s dke.crw 1
scoreboard players operation $fx dke.fs = @s dke.crt
scoreboard players operation $fx dke.fs *= $10 dke.fs
scoreboard players operation $fx dke.fs *= $m1 dke.fs
scoreboard players operation $fx dke.fs += @s dke.crw
execute if score $fx dke.fs matches 1.. run data modify entity @s Glowing set value 0b
execute if score @s dke.crw matches 1 run function dke:fs/sh_item
execute if score @s dke.crw matches 1.. if score $fx dke.fs matches ..16 run function dke:fs/sh_track
execute if score @s dke.crv matches 0 if score $fx dke.fs matches 20 run function dke:fs/sh_shoot
execute if score @s dke.crv matches 0 if score $fx dke.fs matches 40.. run function dke:fs/sh_die
execute if score @s dke.crv matches 1 if score $fx dke.fs matches 21..28 run function dke:fs/sh_track
execute if score @s dke.crv matches 1 if score $fx dke.fs matches 31..38 run function dke:fs/sh_track
execute if score @s dke.crv matches 1 if score $fx dke.fs matches 20 run function dke:fs/ice_bullet
execute if score @s dke.crv matches 1 if score $fx dke.fs matches 30 run function dke:fs/ice_bullet
execute if score @s dke.crv matches 1 if score $fx dke.fs matches 40 run function dke:fs/ice_bullet
execute if score @s dke.crv matches 1 if score $fx dke.fs matches 60.. run function dke:fs/sh_die
# v41: BLAST (crv 3, blaze): marca hasta fx 16, UNA rafaga de 5 cargas en fx 20,23,25,28,30 (como la 1.a rafaga de Crystal Raid), desaparece en fx 50
execute if score @s dke.crv matches 3 if score @s dke.crw matches 1.. if score $fx dke.fs matches ..16 run function dke:fs/sh_track
execute if score @s dke.crv matches 3 if score $fx dke.fs matches 20 run playsound dke:cr.blast_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crv matches 3 if score $fx dke.fs matches 20 run function dke:cr/bl_shot
execute if score @s dke.crv matches 3 if score $fx dke.fs matches 23 run function dke:cr/bl_shot
execute if score @s dke.crv matches 3 if score $fx dke.fs matches 25 run function dke:cr/bl_shot
execute if score @s dke.crv matches 3 if score $fx dke.fs matches 28 run function dke:cr/bl_shot
execute if score @s dke.crv matches 3 if score $fx dke.fs matches 30 run function dke:cr/bl_shot
execute if score @s dke.crv matches 3 if score $fx dke.fs matches 50.. run function dke:fs/sh_die
# SONIC (crv 4, breeze): marca hasta fx 16, UNA sola escopeta de sculk (8 fragmentos) en fx 24 con su sonido en 20, desaparece en fx 40
execute if score @s dke.crv matches 4 if score @s dke.crw matches 1.. if score $fx dke.fs matches ..16 run function dke:fs/sh_track
execute if score @s dke.crv matches 4 if score $fx dke.fs matches 20 run playsound dke:cr.sonic_shot_1 hostile @a[distance=..80] ~ ~ ~ 2 1
execute if score @s dke.crv matches 4 if score $fx dke.fs matches 24 run function dke:cr/sn_f1
execute if score @s dke.crv matches 4 if score $fx dke.fs matches 40.. run function dke:fs/sh_die
