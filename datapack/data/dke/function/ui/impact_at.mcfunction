# Ultimate v127: sin particulas amarillas ni rojas (ahora rosa), centro a 3,9 de alto. Forzar: /function dke:force/ugly_impact
# Ejecutor: marcador central en el suelo. EXPLOSION VISTOSA SIN DANO: solo particulas y sonido. Area (radio 10): nauseas + debilidad 10 s
playsound dke:ui.impact hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1
effect give @a[distance=..10,gamemode=!spectator] minecraft:nausea 10 1 false
effect give @a[distance=..10,gamemode=!spectator] minecraft:weakness 10 1 false
function dke:ui/ring
particle minecraft:flash ~ ~3.9 ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:explosion_emitter ~ ~3.9 ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:dust{color:[1.0,0.55,0.85],scale:2.5} ~ ~3.9 ~ 1.8 1.8 1.8 0 120 force @a[distance=..96]
particle minecraft:dust{color:[1.0,0.8,0.95],scale:2.0} ~ ~3.9 ~ 1.0 1.0 1.0 0 90 force @a[distance=..96]
particle minecraft:firework ~ ~3.9 ~ 0 0 0 0.6 90 force @a[distance=..96]
particle minecraft:crit ~ ~3.9 ~ 0 0 0 1.2 120 force @a[distance=..96]
particle minecraft:electric_spark ~ ~3.9 ~ 0 0 0 1.0 100 force @a[distance=..96]
particle minecraft:end_rod ~ ~3.9 ~ 0 0 0 0.5 70 force @a[distance=..96]
particle minecraft:dragon_breath ~ ~0.3 ~ 5 0.2 5 0.02 120 force @a[distance=..96]
particle minecraft:large_smoke ~ ~0.3 ~ 4 0.2 4 0.04 60 force @a[distance=..96]
# Ultimate v120: explosion en X. Forzar: /function dke:force/ugly_impact
execute rotated as @s run function dke:ui/xfx
# Ultimate v126: choque metalico, metralla de espadas diminutas (sin dano) y grieta en el aire blanca/morada con portal del End. Ejecutor: marcador dke.ui.c. Forzar: /function dke:force/ugly_impact
playsound minecraft:block.anvil.land hostile @a[distance=..64] ~ ~ ~ 1.2 1.8
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 2 0.5
execute rotated as @s run function dke:ui/minis
execute rotated as @s run function dke:ui/rift
