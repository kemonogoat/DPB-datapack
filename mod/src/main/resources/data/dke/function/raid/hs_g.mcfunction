# Ultimate v175: disparo extra del ghast hacia el jugador mas cercano / ejecutor: ghast de la raid / forzar: execute as @e[type=ghast,tag=dke.raider] at @s run function dke:raid/hs_g
scoreboard players set @s dke.rfs 0
execute unless entity @p[gamemode=!spectator,gamemode=!creative,distance=..64] run return 0
execute anchored eyes facing entity @p[gamemode=!spectator,gamemode=!creative,distance=..64] eyes positioned ^ ^ ^2.5 anchored feet run function dke:raid/hs_shot {e:"minecraft:fireball",x:",ExplosionPower:1b"}
playsound minecraft:entity.ghast.shoot hostile @a ~ ~ ~ 4 1
