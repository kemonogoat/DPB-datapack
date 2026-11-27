# t=1: aparece la figura donde esta el jugador objetivo, A SU ALTURA (centro 1 bloque sobre sus pies = pecho), horizontal, de frente al dragon: la direccion dragon -> jugador es la del laser (cualquier direccion horizontal). Ejecutor: global.
kill @e[type=minecraft:marker,tag=dke.vrt.fig]
execute as @a[tag=dke.vrt.t,limit=1] at @s positioned ~ ~1 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.vrt.fig"]}
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s facing entity @e[type=minecraft:ender_dragon,tag=dke.vrt.d,limit=1] feet rotated ~180 0 run tp @s ~ ~ ~ ~ ~
# sonido de carga del sonic boom del warden, a la vez que aparece la figura
# v88: la direccion del laser se redondea a multiplos de 45 grados (solo recto o diagonal). $y = yaw redondeado; $vq = plano de la onda (perpendicular al laser, modulo 180)
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] store result score $y dke.vrt run data get entity @s Rotation[0] 1
scoreboard players set $45 dke.vrt 45
scoreboard players set $90 dke.vrt 90
scoreboard players set $180 dke.vrt 180
scoreboard players operation $y dke.vrt *= $2 dke.vrt
scoreboard players operation $y dke.vrt += $45 dke.vrt
scoreboard players operation $y dke.vrt /= $90 dke.vrt
scoreboard players operation $y dke.vrt *= $45 dke.vrt
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] store result entity @s Rotation[0] float 1 run scoreboard players get $y dke.vrt
scoreboard players operation $vq dke.vrt = $y dke.vrt
scoreboard players add $vq dke.vrt 90
scoreboard players operation $vq dke.vrt %= $180 dke.vrt
