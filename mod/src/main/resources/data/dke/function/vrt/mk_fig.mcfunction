# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# t=1: aparece la figura donde esta el jugador objetivo, A SU ALTURA (centro 1 bloque sobre sus pies = pecho), horizontal, de frente al dragon: la direccion dragon -> jugador es la del laser (cualquier direccion horizontal). Ejecutor: global.
kill @e[type=minecraft:marker,tag=dke.vrt.fig]
execute as @a[tag=dke.vrt.t,limit=1] at @s positioned ~ ~1 ~ run summon minecraft:marker ~ ~ ~ {Tags:["dke.vrt.fig"]}
# DPB mod 1.0.5: la figura ya no esta en el jugador ni de pie: flota a 12 bloques en una direccion al azar, de 3 a 9 bloques mas
# alta, y se inclina en 3D apuntando a su cabeza; el laser (^ ^ ^) sale en angulo hacia el / forzar: /function dke:force/virtue_h
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] store result entity @s Rotation[0] float 1 run random value 0..359
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s rotated ~ 0 run tp @s ^ ^ ^12
scoreboard players set $c100 dke.vrt 100
execute store result score $h dke.vrt run random value 3..9
# DPB mod 1.0.14: diagonal variable: la mitad de las veces como siempre ($dg 0) y la otra mitad ($dg 1) la figura sale mas alta
# (9-12 bloques) y apunta 4 bloques por detras del jugador, por si retrocede / ejecutor: global / forzar: /function dke:force/virtue_h
execute store result score $dg dke.vrt run random value 0..1
execute if score $dg dke.vrt matches 1 store result score $h dke.vrt run random value 9..12
scoreboard players operation $h dke.vrt *= $c100 dke.vrt
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] store result score $py dke.vrt run dpbhook dget y 100
scoreboard players operation $py dke.vrt += $h dke.vrt
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] store result entity @s Pos[1] double 0.01 run scoreboard players get $py dke.vrt
execute as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s facing entity @a[tag=dke.vrt.t,limit=1] eyes run tp @s ~ ~ ~ ~ ~
execute if score $dg dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s rotated ~ 0 positioned as @a[tag=dke.vrt.t,limit=1] run summon minecraft:marker ^ ^1.6 ^4 {Tags:["dke.vrt.aim"]}
execute if score $dg dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] at @s facing entity @e[type=minecraft:marker,tag=dke.vrt.aim,limit=1] feet run tp @s ~ ~ ~ ~ ~
kill @e[type=minecraft:marker,tag=dke.vrt.aim]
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
# DPB mod 1.0.5: el giro ya no se redondea a 45 grados ($y solo da el plano de la onda $vq)
scoreboard players operation $vq dke.vrt = $y dke.vrt
scoreboard players add $vq dke.vrt 90
scoreboard players operation $vq dke.vrt %= $180 dke.vrt
