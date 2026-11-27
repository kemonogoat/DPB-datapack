# Ejecutor: marcador central en el suelo. EXPLOSION VISTOSA SIN DANO: solo particulas y sonido. Area (radio 10): nauseas + debilidad 10 s
playsound dke:ui.impact hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1
effect give @a[distance=..10,gamemode=!spectator] minecraft:nausea 10 1 false
effect give @a[distance=..10,gamemode=!spectator] minecraft:weakness 10 1 false
function dke:ui/ring
particle minecraft:flash ~ ~2.6 ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:explosion_emitter ~ ~2.6 ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:flame ~ ~2.6 ~ 0 0 0 0.9 160 force @a[distance=..96]
particle minecraft:dust{color:[1.0,0.9,0.15],scale:2.5} ~ ~2.6 ~ 1.8 1.8 1.8 0 120 force @a[distance=..96]
particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~2.6 ~ 1.0 1.0 1.0 0 90 force @a[distance=..96]
particle minecraft:firework ~ ~2.6 ~ 0 0 0 0.6 90 force @a[distance=..96]
particle minecraft:crit ~ ~2.6 ~ 0 0 0 1.2 120 force @a[distance=..96]
particle minecraft:electric_spark ~ ~2.6 ~ 0 0 0 1.0 100 force @a[distance=..96]
particle minecraft:end_rod ~ ~2.6 ~ 0 0 0 0.5 70 force @a[distance=..96]
particle minecraft:dragon_breath ~ ~0.3 ~ 5 0.2 5 0.02 120 force @a[distance=..96]
particle minecraft:large_smoke ~ ~0.3 ~ 4 0.2 4 0.04 60 force @a[distance=..96]
