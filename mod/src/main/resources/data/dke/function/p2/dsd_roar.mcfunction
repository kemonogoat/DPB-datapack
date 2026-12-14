# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# rugido previo al SUPER DIVE. Ejecutor: dragon (en su posicion)
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.6
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.8
# Ultimate v108: rugido reforzado (fx.dive.roar, junto a los 2 growl). Ejecutor: dragon. Forzar: /function dke:force/dive_combo
playsound dke:fx.dive.roar hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1
function dke:sdv/start
