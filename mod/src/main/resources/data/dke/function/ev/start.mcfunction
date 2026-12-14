# DPB mod 1.0.69: ATAQUE EVOLVED VORTEX | Prime (fase 3) | id 16
# DPB mod 1.0.69: ATAQUE que hace: tridente negro; donde cae, vortice con columna de humo y 5 beacons negros que giran y se alejan / ejecutor: dragon / forzar: /dpb attack evolved_vortex
# EVOLVED VORTEX (v221). Ejecutor: dragon (NO queda quieto). Lanza un tridente con glow negro a un jugador; donde cae nace un vortice: 3 s despues columna de humo + circulo de 5 beacons negros girando alrededor del tridente; 2 s despues los beacons se alejan a 3 b/s durante 20 s (siguen girando). Se repite 2 veces (2o tridente al soltarse los beacons del 1o).
execute if score $va dke.ev matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @s add trueEnding_inattack
tag @s add dke.ev.mark
kill @e[tag=dke.ev]
scoreboard players set $va dke.ev 1
scoreboard players set $cyc dke.ev 0
scoreboard players set $vid dke.ev 0
scoreboard players set $id dke.ev 0
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.7
# Ultimate v116: colores de los efectos. Ejecutor: dragon. Forzar: /function dke:force/evolved_vortex
function dke:ev/colors
