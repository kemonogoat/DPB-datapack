# ejecutor: Chimera/clon. 3 minas bajo el jugador objetivo (grupo $grp)
scoreboard players operation $grp dke.cb = @s dke.cbg
scoreboard players operation $t dke.cb = @s dke.crp
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cb at @s run function dke:cb/mine3
