# Ultimate v120: carga en el origen del rayo los ultimos 14 ticks antes de disparar. Ejecutor: marcador dke.sk.o. Forzar: /function dke:force/shocktrain
function dke:vfx/conv {c:"[1.0,0.075,0.973]"}
particle minecraft:electric_spark ~ ~ ~ 0.8 0.8 0.8 0.2 4 force @a[distance=..160]
execute if score $skr dke.sk matches 1 if score $skc dke.sk matches 30 run playsound minecraft:block.beacon.activate hostile @a[distance=..96] ~ ~ ~ 2 1.6
