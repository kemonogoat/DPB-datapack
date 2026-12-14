# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v235: cada robo hace 1 de dano (player_attack) al jugador / ejecutor: blaze LIFE STEAL / forzar: /function dke:force/crystal_raid_mob_v {v:7}
# sale una particula de redstone del jugador objetivo (o el mas cercano si no esta)
scoreboard players add @s dke.lsn 1
scoreboard players operation $m dke.cr = @s dke.lsn
scoreboard players operation $m dke.cr %= $c2 dke.cr
scoreboard players operation $t dke.cr = @s dke.crp
scoreboard players set $ok dke.cr 0
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s positioned ~ ~1.2 ~ run function dke:cr/ls_pm
execute if score $ok dke.cr matches 0 at @p[gamemode=!spectator] positioned ~ ~1.2 ~ run function dke:cr/ls_pm
# DPB mod 1.0.5: borde rojo que late en la pantalla del jugador al que le roban vida (30 ticks; cada robo lo renueva)
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr run function dke:dv/c {c:"drain @s 30"}
execute if score $ok dke.cr matches 0 as @p[gamemode=!spectator] run function dke:dv/c {c:"drain @s 30"}
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr run return run damage @s 1 minecraft:player_attack by @e[type=minecraft:blaze,tag=dke.ls.b,sort=nearest,limit=1]
execute as @p[gamemode=!spectator] run damage @s 1 minecraft:player_attack by @e[type=minecraft:blaze,tag=dke.ls.b,sort=nearest,limit=1]
