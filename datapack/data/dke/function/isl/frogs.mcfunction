# Ultimate v163: ISLA JARDIN: 4 ranas en la orilla del estanque (templada, calida y fria) / ejecutor: marcador dke.isl.pd / forzar: execute as @e[type=marker,tag=dke.isl.pd] at @s run function dke:isl/frogs
summon minecraft:frog ~5 ~1 ~1 {Tags:["dke.isl.an"],PersistenceRequired:1b,variant:"minecraft:temperate"}
summon minecraft:frog ~-5 ~1 ~-1 {Tags:["dke.isl.an"],PersistenceRequired:1b,variant:"minecraft:warm"}
summon minecraft:frog ~1 ~1 ~4 {Tags:["dke.isl.an"],PersistenceRequired:1b,variant:"minecraft:cold"}
summon minecraft:frog ~-1 ~1 ~-4 {Tags:["dke.isl.an"],PersistenceRequired:1b,variant:"minecraft:temperate"}
