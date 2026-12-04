# Ultimate v198: a25: zombie bebe (dke.cpnjz) + creeper cargado encendido (dke.cpnjc; Fuse 230 y ExplosionRadius 0: la explosion de verdad nunca rompe nada) en el suelo hacia el jugador / ejecutor: dragon / forzar: /function dke:force/cp/a25
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.cpnt
execute facing entity @a[tag=dke.cpnt,limit=1] feet positioned ^ ^ ^10 positioned over motion_blocking_no_leaves run summon minecraft:zombie ~ ~ ~ {IsBaby:1b,Tags:["dke.cpn","dke.cpnjz"],PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"dke:empty",Passengers:[{id:"minecraft:creeper",powered:1b,ignited:1b,Fuse:230s,ExplosionRadius:0b,Glowing:1b,PersistenceRequired:1b,DeathLootTable:"dke:empty",Tags:["dke.cpn","dke.cpnjc","dke.f1cre"]}]}
execute as @e[type=minecraft:zombie,tag=dke.cpnjz,limit=1] at @s run particle minecraft:portal ~ ~0.8 ~ 0.5 0.8 0.5 0.5 60 force @a[distance=..96]
execute as @e[type=minecraft:zombie,tag=dke.cpnjz,limit=1] at @s run playsound minecraft:entity.evoker.prepare_summon hostile @a[distance=..64] ~ ~ ~ 2 1.2
tag @a remove dke.cpnt
