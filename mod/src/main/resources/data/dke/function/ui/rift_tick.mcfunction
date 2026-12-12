# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v126: grieta viva: se dibuja cada 2 ticks (cada 4 al final, cuando se cierra), suelta portal del End morado y desaparece a los 60 ticks. Ejecutor: marcador dke.ui.rift (p2/tick). Forzar: /function dke:force/ugly_impact
scoreboard players add @s dke.ui 1
scoreboard players operation #rq dke.ui = @s dke.ui
scoreboard players operation #rq dke.ui %= #4 dke.ui
execute if score @s dke.ui matches ..44 if score #rq dke.ui matches 0 run function dke:ui/rift_draw
execute if score @s dke.ui matches ..44 if score #rq dke.ui matches 2 run function dke:ui/rift_draw
execute if score @s dke.ui matches 45.. if score #rq dke.ui matches 0 run function dke:ui/rift_draw
dpbvfx shape portal 1 0 B040FF 0,0,0,1.6,1.6,1.6,0.6,10
dpbvfx shape portal 1 0 C060FF 0,0,0,0.5,0.5,0.5,0.06,6
execute if score @s dke.ui matches 20 run playsound minecraft:block.portal.ambient hostile @a[distance=..48] ~ ~ ~ 0.6 1.6
execute if score @s dke.ui matches 60.. run dpbvfx shape portal 1 0 C060FF 0,0,0,0.3,0.3,0.3,0.3,50
execute if score @s dke.ui matches 60.. run kill @s
