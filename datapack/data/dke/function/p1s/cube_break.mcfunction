# El dragon queda libre: el cubo se rompe
particle minecraft:end_rod ~ ~ ~ 9 9 9 0.25 250 force
particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force
playsound minecraft:block.glass.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.6
playsound minecraft:block.beacon.deactivate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7
