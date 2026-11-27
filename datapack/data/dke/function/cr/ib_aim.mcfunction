# ejecutor: esfera detenida. Apunta al jugador (la marca lo sigue) y guarda el alcance (dke.lsh = pasos hasta el + 20)
scoreboard players operation $t dke.cr = @s dke.crp
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s run function dke:cr/body
execute unless entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] run return 0
execute facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run tp @s ~ ~ ~ ~ ~
scoreboard players set $n dke.cr 0
execute facing entity @e[type=minecraft:marker,tag=dke.cr.t,limit=1] feet run function dke:cr/ib_len
scoreboard players add $n dke.cr 20
scoreboard players operation @s dke.lsh = $n dke.cr
kill @e[type=minecraft:marker,tag=dke.cr.t]
