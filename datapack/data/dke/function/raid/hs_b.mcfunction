# Ultimate v175: disparo extra del blaze hacia el jugador mas cercano / ejecutor: blaze de la raid / forzar: execute as @e[type=blaze,tag=dke.raider] at @s run function dke:raid/hs_b
execute unless entity @p[gamemode=!spectator,gamemode=!creative,distance=..64] run return 0
execute anchored eyes facing entity @p[gamemode=!spectator,gamemode=!creative,distance=..64] eyes positioned ^ ^ ^1 anchored feet run function dke:raid/hs_shot {e:"minecraft:small_fireball",x:""}
playsound minecraft:entity.blaze.shoot hostile @a ~ ~ ~ 2 1
