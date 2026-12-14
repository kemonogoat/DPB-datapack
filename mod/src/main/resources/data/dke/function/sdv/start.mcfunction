# DPB mod 1.0.69: ATAQUE SUPER DIVE | Prime (fase 3) | id -
# DPB mod 1.0.69: ATAQUE que hace: carga y dive de TRU.E; al impactar, onda vertical y horizontal y 3 beacons hacia el jugador (tambien lo lanza DragonBrain) / ejecutor: dragon / forzar: /dpb attack super_dive
# SUPER DIVE (v189): sonido de carga y luego el dive de TRU.E (bosstime 1001); al impactar, onda expansiva vertical (la de la fase 3) + horizontal y 3 beacons en secuencia hacia el jugador (sin rastro de fuego). Ejecutor: dragon.
tag @s add dke.sdv
scoreboard players set @s trueEnding_bosstime 1001
playsound minecraft:entity.warden.sonic_charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.8
playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.5
# Ultimate v108: sonido de carga custom (fx.dive.charge) y colores. Ejecutor: dragon. Forzar: /function dke:force/super_dive
function dke:dvx/colors
playsound dke:fx.dive.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1
