# DPB mod 1.0.69: parte de METEOR BURST (Prime)
# Ultimate v90: ahora son item_display (magical fire charge de Illager Invasion). Ejecutor: igual que abajo. Forzar: /function dke:force/meteor_burst
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): fin y limpieza (tambien desde p2/sq_reset). Ejecutor: cualquiera. Forzar: /function dke:force/meteor_burst
kill @e[type=minecraft:item_display,tag=dke.mbfrag]
execute as @e[type=minecraft:ender_dragon,tag=dke.mb.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.mb.mark] remove dke.mb.mark
scoreboard players set $mba dke.mb 0
scoreboard players set $mbt dke.mb 0
