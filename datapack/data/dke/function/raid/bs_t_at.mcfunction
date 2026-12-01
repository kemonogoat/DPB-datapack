# Ultimate v172: crea el wither quieto de la oleada 7 (500 HP, sin la carga de aparicion) y su marcador de seguimiento (dke.rbmt) / ejecutor: servidor, encima del pincho / forzar: function dke:raid/bs_wither
kill @e[type=minecraft:wither,tag=dke.rbt]
kill @e[type=minecraft:marker,tag=dke.rbmt]
summon minecraft:wither ~ ~ ~ {Tags:["dke.rboss","dke.rbt","dke.rbf"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Glowing:1b,Invul:0,DeathLootTable:"minecraft:empty",Rotation:[0.0f,0.0f],attributes:[{id:"minecraft:generic.max_health",base:500.0d}],Health:500.0f}
team join dke_rbt @e[type=minecraft:wither,tag=dke.rbt]
summon minecraft:marker ~ ~ ~ {Tags:["dke.rbm","dke.rbmt"]}
particle minecraft:smoke ~ ~1.5 ~ 0.8 1 0.8 0.05 80 force @a[distance=..200]
particle minecraft:flash ~ ~1.5 ~ 0 0 0 0 1 force @a[distance=..200]
playsound minecraft:entity.wither.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7 0.4
