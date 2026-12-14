# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# Ultimate v127: sin particulas amarillas ni rojas (ahora rosa), centro a 3,9 de alto. Forzar: /function dke:force/ugly_impact
# Ejecutor: marcador central en el suelo. EXPLOSION VISTOSA SIN DANO: solo particulas y sonido. Area (radio 10): nauseas + debilidad 10 s
playsound dke:ui.impact hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1
effect give @a[distance=..10,gamemode=!spectator] minecraft:nausea 10 1 false
effect give @a[distance=..10,gamemode=!spectator] minecraft:weakness 10 1 false
# DPB mod 1.0.33: explosion de lineas (blast) sin particulas cuadradas. Ejecutor: marcador central. Forzar: /dpb attack ugly_impact
dpbvfx lines blast ~ ~3.9 ~ 1.1 0 FF2E4D 22
# Ultimate v120: explosion en X. Forzar: /function dke:force/ugly_impact
execute rotated as @s run function dke:ui/xfx
# Ultimate v126: choque metalico, metralla de espadas diminutas (sin dano) y grieta en el aire blanca/morada con portal del End. Ejecutor: marcador dke.ui.c. Forzar: /function dke:force/ugly_impact
playsound minecraft:block.anvil.land hostile @a[distance=..64] ~ ~ ~ 1.2 1.8
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 2 0.5
execute rotated as @s run function dke:ui/minis
# DPB mod 1.0.33: X DIBUJADA a pincel (inkx: 2 trazos a mano, 24 bloques) en vez de la X de lineas rectas (xcut). Ejecutor: marcador dke.ui.c. Forzar: /dpb attack ugly_impact
execute rotated as @s run dpbvfx lines inkx ~ ~3.9 ~ 24 0 FF2E4D 44
playsound minecraft:block.glass.break hostile @a[distance=..64] ~ ~ ~ 2 0.5
