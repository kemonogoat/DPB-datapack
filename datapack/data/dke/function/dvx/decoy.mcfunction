# Ultimate v108: senuelo del triple dive: aviso + silbido al aparecer (una vez), estela de caida y anillo en el suelo. Ejecutor: dragon senuelo (trueEnding_mirrordragon). Forzar: /function dke:force/dive_combo
execute unless entity @s[tag=dke.dvw] run playsound dke:fx.dive.warn hostile @a[predicate=dke:dragon_lair] ~ ~-100 ~ 5 1.1
execute unless entity @s[tag=dke.dvw] run playsound dke:fx.dive.fall hostile @a[predicate=dke:dragon_lair] ~ ~-60 ~ 5 0.95
tag @s add dke.dvw
function dke:dvx/trail_fall with storage dke:dvx fx
execute if score $dvm dke.sq matches 0 at @s positioned over motion_blocking run function dke:dvx/ring_sel
