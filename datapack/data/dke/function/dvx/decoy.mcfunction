# Ultimate v108: senuelo del triple dive: aviso + silbido al aparecer (una vez), estela de caida y anillo en el suelo. Ejecutor: dragon senuelo (trueEnding_mirrordragon). Forzar: /function dke:force/dive_combo
execute unless entity @s[tag=dke.dvw] run playsound dke:fx.dive.warn hostile @a[predicate=dke:dragon_lair] ~ ~-100 ~ 5 1.1
execute unless entity @s[tag=dke.dvw] run playsound dke:fx.dive.fall hostile @a[predicate=dke:dragon_lair] ~ ~-60 ~ 5 0.95
# Ultimate v118: cada senuelo con su color (dke.dvd1 / dke.dvd2) y estela fantasma. Forzar: /function dke:force/triple_dive (o super_dive)
execute unless entity @s[tag=dke.dvw] unless entity @e[type=minecraft:ender_dragon,tag=dke.dvd1,limit=1] run tag @s add dke.dvd1
execute unless entity @s[tag=dke.dvw] unless entity @s[tag=dke.dvd1] run tag @s add dke.dvd2
tag @s add dke.dvw
execute if entity @s[tag=dke.dvd1] run function dke:dvx/ghost with storage dke:dvx fxd1
execute if entity @s[tag=dke.dvd2] run function dke:dvx/ghost with storage dke:dvx fxd2
function dke:dvx/trail_fall with storage dke:dvx fx
execute if score $dvm dke.sq matches 0 if entity @s[tag=dke.dvd1] at @s positioned over motion_blocking run function dke:dvx/ring_seld {s:"fxd1"}
execute if score $dvm dke.sq matches 0 if entity @s[tag=dke.dvd2] at @s positioned over motion_blocking run function dke:dvx/ring_seld {s:"fxd2"}
