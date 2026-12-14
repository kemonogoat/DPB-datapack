# DPB mod 1.0.69: parte de SUPER DIVE (Prime)
# beacon del SUPER DIVE. Ejecutor: el display. 0,45 b/tick, 223 ticks, SIN rastro de fuego; explosion de creeper cargado (vrt/mv_hit) al tocar a un jugador.
tp @s ^ ^ ^0.45
# Ultimate v108: chispas detras del beacon. Ejecutor: el display. Forzar: /function dke:force/super_dive
particle minecraft:electric_spark ^ ^0.4 ^-0.6 0.3 0.3 0.3 0.05 1 force @a[distance=..96]
particle minecraft:end_rod ^ ^0.3 ^-1 0.2 0.2 0.2 0.01 1 force @a[distance=..96]
scoreboard players add @s dke.hzang 1
# Ultimate v118: rayo animado. Forzar: /function dke:force/triple_dive (o super_dive)
function dke:sdv/mv_fx with storage dke:dvx fx
execute if score @s dke.hzang matches 223.. run return run kill @s
tag @a remove dke.f1bhit
execute positioned ~-1.5 -64 ~-1.5 as @a[dx=3,dy=400,dz=3,gamemode=!spectator,limit=1] at @s run function dke:vrt/mv_hit
execute if entity @a[tag=dke.f1bhit,limit=1] run kill @s
tag @a remove dke.f1bhit
