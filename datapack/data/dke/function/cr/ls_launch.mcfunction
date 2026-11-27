# sale una particula de redstone del jugador objetivo (o el mas cercano si no esta)
scoreboard players add @s dke.lsn 1
scoreboard players operation $m dke.cr = @s dke.lsn
scoreboard players operation $m dke.cr %= $c2 dke.cr
scoreboard players operation $t dke.cr = @s dke.crp
scoreboard players set $ok dke.cr 0
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s positioned ~ ~1.2 ~ run function dke:cr/ls_pm
execute if score $ok dke.cr matches 0 at @p[gamemode=!spectator] positioned ~ ~1.2 ~ run function dke:cr/ls_pm
