# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: destello del mod; ejecutor: breeze de hielo / forzar: Crystal Raid o Chimera
# v53 ejecutor: breeze de hielo. Dispara 1 proyectil tipo SHOCKTRAIN hacia la ultima marca (ciclo 1,5 s = 18 marcando + 2 espera + 10 sin vara). Cargador de 6 disparos; 3 cargadores (18 disparos) con 2 recargas con 1 recarga entre ellos; la torre (dke.st) muere tras el 10.o
scoreboard players add @s dke.crn 1
scoreboard players set @s dke.crw 0
playsound dke:cr.ice_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:dv/c {c:"flash ~ ~ ~ 8fd8ff 3 6"}
scoreboard players operation $t dke.cr = @s dke.crp
execute as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] at @s run function dke:cr/ib_spawn
kill @e[type=minecraft:item_display,tag=dke.cr.h,distance=..4]
scoreboard players operation @s dke.crm = @s dke.crn
scoreboard players operation @s dke.crm %= $c8 dke.cr
execute if score @s dke.crm matches 1..7 run scoreboard players set @s dke.crs 2
execute if score @s dke.crm matches 0 run scoreboard players set @s dke.crs 5
execute if score @s dke.crn matches 24.. run scoreboard players set @s dke.crs 6
execute if entity @s[tag=dke.st] if score @s dke.crn matches 12.. run scoreboard players set @s dke.crs 6
execute if score @s dke.crs matches 5 run dpbhook dset invul 1
