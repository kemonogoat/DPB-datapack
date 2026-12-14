# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
# Ejecutor: tridente volando, en su posicion. Velocidad de los ojos de ender de las torres: 2 bloques/tick (40 b/s), en 8 sub-pasos de 0,25 comprobando bloque y jugador en cada uno; se clava en el primer bloque solido. Dano de 10 al primer jugador que toque (y sigue hasta clavarse)
scoreboard players add @s dke.omt 1
scoreboard players set $k dke.omt 0
function dke:omt/fly_step
execute unless entity @s[tag=dke.omt.f] run return 0
# Ultimate v121: estela del tridente. Forzar: /function dke:force/omnitrident (o corona_shotgun)
# DPB mod 1.0.33: en CORONA SHOTGUN ($cs 1) la estela es /dpbvfx trail (puesta en omt/cs_throw): sin particulas. Ejecutor: tridente volando. Forzar: /dpb attack corona_shotgun
execute if score $cs dke.omt matches 0 if entity @s[tag=dke.omt.g] run particle minecraft:dust{color:[0.333,0.835,1.0],scale:1.5} ~ ~ ~ 0.1 0.1 0.1 0 2 force @a[distance=..160]
execute if score $cs dke.omt matches 0 unless entity @s[tag=dke.omt.g] run particle minecraft:dust{color:[1.0,0.85,0.25],scale:1.1} ~ ~ ~ 0.05 0.05 0.05 0 1 force @a[distance=..160]
execute if score $cs dke.omt matches 0 if score $m2 dke.omt matches 1 run particle minecraft:electric_spark ~ ~ ~ 0.1 0.1 0.1 0.05 1 force @a[distance=..160]
execute if score @s dke.omt matches 100.. run return run function dke:omt/stick
execute if entity @s[y=-64,dy=100] run return run function dke:omt/stick
execute if score $m2 dke.omt matches 0 run function dke:omt/draw
