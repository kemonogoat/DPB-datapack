# v116: 12 balas en circulo (radio 2) mirando al jugador; retraso 0,4..44 ticks (dke.sbd). Ejecutor: posicion del racimo (sb/volley)
scoreboard players set $sbd dke.compat 0
execute positioned ^2.0 ^0.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^1.73 ^1.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^1.0 ^1.73 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^0.0 ^2.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-1.0 ^1.73 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-1.73 ^1.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-2.0 ^0.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-1.73 ^-1.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-1.0 ^-1.73 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^-0.0 ^-2.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^1.0 ^-1.73 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
execute positioned ^1.73 ^-1.0 ^ run function dke:sb/spawn
scoreboard players add $sbd dke.compat 4
particle minecraft:reverse_portal ~ ~ ~ 1.5 1.5 1.5 0.05 40 force @a[distance=..96]
playsound minecraft:entity.shulker.open hostile @a[distance=..80] ~ ~ ~ 2 0.8
