# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Ejecutor: tridente clavado y conectado por cables. Toca = explosion de creeper cargado (siempre, desde la conexion); brilla solo en la fase letal (hitbox ~1 bloque, cuerpo de 2,4 bloques)
execute if score $cs dke.omt matches 0 if score $lethal dke.omt matches 1 run particle minecraft:firework ^ ^ ^-1.2 0.1 0.2 0.6 0.03 1 force @a[distance=..96]
execute if score $cs dke.omt matches 0 if score $lethal dke.omt matches 1 if score $pr dke.omt matches 1 run particle minecraft:flash ^ ^ ^-1.2 0 0 0 0 1 force @a[distance=..96]
# DPB mod 1.0.33: CORONA SHOTGUN letal: chispazo de lineas (lines zap) en el cuerpo del tridente cada 6 ticks en vez de fuegos artificiales. Ejecutor: tridente clavado. Forzar: /dpb attack corona_shotgun
execute if score $cs dke.omt matches 1 if score $lethal dke.omt matches 1 if score $pr dke.omt matches 1 run dpbvfx lines zap ^ ^ ^-1.2 0.4 0 3D7BFF 6
execute positioned ^ ^ ^-0.4 as @a[gamemode=!spectator,distance=..1.2,scores={dke.omx=0}] at @s run function dke:omt/boom
execute positioned ^ ^ ^-1.0 as @a[gamemode=!spectator,distance=..1.2,scores={dke.omx=0}] at @s run function dke:omt/boom
execute positioned ^ ^ ^-1.6 as @a[gamemode=!spectator,distance=..1.2,scores={dke.omx=0}] at @s run function dke:omt/boom
execute positioned ^ ^ ^-2.2 as @a[gamemode=!spectator,distance=..1.2,scores={dke.omx=0}] at @s run function dke:omt/boom
