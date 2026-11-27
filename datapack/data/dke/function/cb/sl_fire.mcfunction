# ejecutor: Chimera. Marca 2 bloques sobre el objetivo y dibuja el rayo hasta ahi
scoreboard players operation $t dke.cr = @s dke.crp
playsound dke:cr.ice_crystal_shot hostile @a[distance=..80] ~ ~ ~ 1 1
particle minecraft:flash ~ ~1.2 ~ 0 0 0 0 1 force @a[distance=..64]
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s run function dke:cb/sl_mk
scoreboard players set $sn dke.cb 0
execute positioned ~ ~1 ~ facing entity @n[type=minecraft:marker,tag=dke.cb.sln] feet run function dke:cb/sl_line
tag @e[type=minecraft:marker,tag=dke.cb.sln] remove dke.cb.sln
