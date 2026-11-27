# ejecutor: bala, en su posicion. Elige un jugador al azar y sale en linea recta hacia sus ojos a 0,8 bloques/tick (Motion calculado con un marcador en 0 0 0)
scoreboard players set @s dke.sbd -1
tag @r[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] add dke.sbt
execute unless entity @a[tag=dke.sbt,limit=1] run return run kill @s
execute unless entity @e[type=minecraft:marker,tag=dke.sbv,limit=1] run summon minecraft:marker 0.0 0.0 0.0 {Tags:["dke.sbv"]}
execute facing entity @a[tag=dke.sbt,limit=1] eyes positioned 0.0 0.0 0.0 run tp @e[type=minecraft:marker,tag=dke.sbv,limit=1] ^ ^ ^0.8
data modify entity @s Motion set from entity @e[type=minecraft:marker,tag=dke.sbv,limit=1] Pos
tag @a[tag=dke.sbt] remove dke.sbt
playsound minecraft:entity.shulker.shoot hostile @a[distance=..64] ~ ~ ~ 1.5 1.1
particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.03 5 force @a[distance=..64]
