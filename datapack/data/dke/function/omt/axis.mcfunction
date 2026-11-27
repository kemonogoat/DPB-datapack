# Ejecutor: tridente clavado y conectado por cables. Toca = explosion de creeper cargado (siempre, desde la conexion); brilla solo en la fase letal (hitbox ~1 bloque, cuerpo de 2,4 bloques)
execute if score $lethal dke.omt matches 1 run particle minecraft:firework ^ ^ ^-1.2 0.1 0.2 0.6 0.03 1 force @a[distance=..96]
execute if score $lethal dke.omt matches 1 if score $pr dke.omt matches 1 run particle minecraft:flash ^ ^ ^-1.2 0 0 0 0 1 force @a[distance=..96]
execute positioned ^ ^ ^-0.4 as @a[gamemode=!spectator,distance=..1.2,scores={dke.omx=0}] at @s run function dke:omt/boom
execute positioned ^ ^ ^-1.0 as @a[gamemode=!spectator,distance=..1.2,scores={dke.omx=0}] at @s run function dke:omt/boom
execute positioned ^ ^ ^-1.6 as @a[gamemode=!spectator,distance=..1.2,scores={dke.omx=0}] at @s run function dke:omt/boom
execute positioned ^ ^ ^-2.2 as @a[gamemode=!spectator,distance=..1.2,scores={dke.omx=0}] at @s run function dke:omt/boom
