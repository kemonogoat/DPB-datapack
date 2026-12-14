# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# Ejecutor: dragon, en su posicion. escopeta de sonic booms dispersados (5 puntos al azar cerca del mismo jugador)
tag @a remove dke.ds.t
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.ds.t
execute unless entity @a[tag=dke.ds.t,limit=1] run return 0
playsound minecraft:entity.warden.sonic_charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1
function dke:ds/sg_start
