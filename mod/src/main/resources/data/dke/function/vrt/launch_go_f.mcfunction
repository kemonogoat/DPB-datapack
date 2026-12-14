# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# v361: sale el trio: centro hacia el jugador, los otros dos a -30 y +30 grados. Ejecutor: marcador de la figura, rotacion = hacia el jugador
execute rotated ~-30 0 run function dke:vrt/launch_go_one
execute rotated ~ 0 run function dke:vrt/launch_go_one
execute rotated ~30 0 run function dke:vrt/launch_go_one
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.6
playsound minecraft:entity.wither.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
