# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# Ejecutor: dragon, en su posicion. Escopeta de sonic booms dispersados sobre el jugador $dke.ds.t (como la fase 1)
kill @e[type=minecraft:marker,tag=dke.ds.sg]
execute as @a[tag=dke.ds.t,limit=1] at @s run function dke:ds/sg_spawn
execute as @a[tag=dke.ds.t,limit=1] at @s run playsound minecraft:entity.warden.sonic_charge hostile @s ~ ~ ~ 2.8 1
scoreboard players set $sg dke.ds 1
