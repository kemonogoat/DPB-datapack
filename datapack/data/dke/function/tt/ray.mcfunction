# linea 3D hasta la torre: wax_off (1 por bloque, solo en los ticks de renovacion $pr=1) y dano 2 (dke:cable) cada 10 ticks por jugador
scoreboard players add $n dke.tt 1
execute if score $pr dke.tt matches 1 run particle minecraft:wax_off ~ ~ ~ 0 0 0 0 1 force @a[distance=..96]
# Ultimate v119: pulsos que viajan por el cable (cada 12 bloques). Forzar: /function dke:force/towertrident
scoreboard players operation $cq dke.tt = $n dke.tt
scoreboard players operation $cq dke.tt %= $12 dke.tt
execute if score $cq dke.tt = $cp dke.tt run function dke:tt/pulse with storage dke:tt fx
execute as @a[gamemode=!spectator,distance=..1.3] unless score @s dke.ttc matches 1.. run function dke:tt/zap
execute if entity @e[type=minecraft:marker,tag=dke.tt.s,distance=..1.3,limit=1] run return 0
execute unless score $n dke.tt matches 220.. positioned ^ ^ ^1 run function dke:tt/ray
