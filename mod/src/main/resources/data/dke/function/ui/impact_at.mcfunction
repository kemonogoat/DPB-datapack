# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v127: sin particulas amarillas ni rojas (ahora rosa), centro a 3,9 de alto. Forzar: /function dke:force/ugly_impact
# Ejecutor: marcador central en el suelo. EXPLOSION VISTOSA SIN DANO: solo particulas y sonido. Area (radio 10): nauseas + debilidad 10 s
playsound dke:ui.impact hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1
effect give @a[distance=..10,gamemode=!spectator] minecraft:nausea 10 1 false
effect give @a[distance=..10,gamemode=!spectator] minecraft:weakness 10 1 false
function dke:ui/ring
dpbvfx puff flash ~ ~3.9 ~ 0 0 0 0 1 1 FFFFFF
dpbvfx puff boom ~ ~3.9 ~ 0 0 0 0 1 2.5 FFB070
# Ultimate v120: explosion en X. Forzar: /function dke:force/ugly_impact
dpbvfx shape glow 2.5 0 [1.0,0.55,0.85] 0,3.9,0,1.8,1.8,1.8,0,120
dpbvfx shape glow 2.0 0 [1.0,0.8,0.95] 0,3.9,0,1.0,1.0,1.0,0,90
dpbvfx shape spark 1 0 FFFFFF 0,3.9,0,0,0,0,0.6,90 0,3.9,0,0,0,0,0.5,70
dpbvfx shape spark 1 0 FFF2B0 0,3.9,0,0,0,0,1.2,120
dpbvfx shape spark 1 0 A0E8FF 0,3.9,0,0,0,0,1.0,100
dpbvfx shape portal 1.2 0 E060FF 0,0.3,0,5,0.2,5,0.02,120
dpbvfx shape smoke 1.2 0 2A2A2A 0,0.3,0,4,0.2,4,0.04,60
execute rotated as @s run function dke:ui/xfx
# Ultimate v126: choque metalico, metralla de espadas diminutas (sin dano) y grieta en el aire blanca/morada con portal del End. Ejecutor: marcador dke.ui.c. Forzar: /function dke:force/ugly_impact
playsound minecraft:block.anvil.land hostile @a[distance=..64] ~ ~ ~ 1.2 1.8
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 2 0.5
execute rotated as @s run function dke:ui/minis
execute rotated as @s run function dke:ui/rift
