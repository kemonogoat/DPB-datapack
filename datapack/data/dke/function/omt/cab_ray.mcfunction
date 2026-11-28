scoreboard players add $n dke.omt 1
# cable = una linea de particulas wax_off (no caen), 1 por bloque, solo en los ticks de renovacion ($pr=1)
execute if score $pr dke.omt matches 1 run particle minecraft:wax_off ~ ~0.3 ~ 0 0 0 0 1 force @a[distance=..96]
# danio: 6 (dke:cable) cada 10 ticks por jugador (cooldown en su score dke.omt), una vez por jugador y tick
execute if score $lethal dke.omt matches 1 as @a[gamemode=!spectator,distance=..1.3] unless score @s dke.omt matches 1.. run function dke:omt/zap
# llegada: el extremo del dorado esta en horizontal (cualquier altura)
execute positioned ~-1.2 -64 ~-1.2 if entity @e[type=minecraft:marker,tag=dke.omt.gt,dx=2.4,dy=400,dz=2.4,limit=1] run return 0
execute unless score $n dke.omt matches 200.. positioned ^ ^ ^1 positioned over motion_blocking run function dke:omt/cab_ray
