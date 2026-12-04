# Ultimate v198: a24: el huevo se rompe y sale el creeper lanzador (dke.cpncr, dke.f1cre) / ejecutor: marcador dke.cpnem / forzar: /function dke:force/cp/a24
summon minecraft:creeper ~ ~0.2 ~ {Tags:["dke.cpn","dke.cpncr","dke.f1cre"],Fuse:32767s,ExplosionRadius:0b,PersistenceRequired:1b,DeathLootTable:"dke:empty"}
particle minecraft:item{item:{id:"minecraft:creeper_spawn_egg"}} ~ ~0.5 ~ 0.3 0.3 0.3 0.1 20 force @a[distance=..96]
particle minecraft:poof ~ ~0.5 ~ 0.4 0.4 0.4 0.05 15 force @a[distance=..96]
playsound minecraft:entity.turtle.egg_crack hostile @a[distance=..48] ~ ~ ~ 2 0.8
playsound minecraft:entity.creeper.hurt hostile @a[distance=..48] ~ ~ ~ 1.5 1.2
scoreboard players set $cr dke.f1 1
scoreboard players set $cc dke.f1 0
kill @s
