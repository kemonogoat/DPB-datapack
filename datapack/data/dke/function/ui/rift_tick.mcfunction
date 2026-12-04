# Ultimate v126: grieta viva: se dibuja cada 2 ticks (cada 4 al final, cuando se cierra), suelta portal del End morado y desaparece a los 60 ticks. Ejecutor: marcador dke.ui.rift (p2/tick). Forzar: /function dke:force/ugly_impact
scoreboard players add @s dke.ui 1
scoreboard players operation #rq dke.ui = @s dke.ui
scoreboard players operation #rq dke.ui %= #4 dke.ui
execute if score @s dke.ui matches ..44 if score #rq dke.ui matches 0 run function dke:ui/rift_draw
execute if score @s dke.ui matches ..44 if score #rq dke.ui matches 2 run function dke:ui/rift_draw
execute if score @s dke.ui matches 45.. if score #rq dke.ui matches 0 run function dke:ui/rift_draw
particle minecraft:portal ~ ~ ~ 1.6 1.6 1.6 0.6 10 force @a[distance=..128]
particle minecraft:reverse_portal ~ ~ ~ 0.5 0.5 0.5 0.06 6 force @a[distance=..128]
execute if score @s dke.ui matches 20 run playsound minecraft:block.portal.ambient hostile @a[distance=..48] ~ ~ ~ 0.6 1.6
execute if score @s dke.ui matches 60.. run particle minecraft:reverse_portal ~ ~ ~ 0.3 0.3 0.3 0.3 50 force @a[distance=..128]
execute if score @s dke.ui matches 60.. run kill @s
