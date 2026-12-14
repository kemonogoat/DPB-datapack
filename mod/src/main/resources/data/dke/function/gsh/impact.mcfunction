# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Ejecutor: global. El dragon acaba de golpear el suelo con el dive de TRU.E: TODOS los jugadores del lair reciben levitacion 75 durante 1 s de forma instantanea.
scoreboard players set $ph dke.gs 3
scoreboard players set $it dke.gs 0
effect give @a[predicate=dke:dragon_lair,gamemode=!spectator] minecraft:levitation 1 75 true
tag @a[predicate=dke:dragon_lair,gamemode=!spectator] add dke.gs.up
# Ultimate v113: cada jugador lanzado: sonido, anillo y rayo de gateway bajo el. Ejecutor: global. Forzar: /function dke:force/gravity_shock
execute as @a[tag=dke.gs.up] at @s run function dke:gsh/lift_fx with storage dke:dvx fx
