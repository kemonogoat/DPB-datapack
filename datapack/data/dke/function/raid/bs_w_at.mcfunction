# Ultimate v172: crea el warden quieto de la oleada 5 y su marcador de seguimiento (dke.rbmw) / ejecutor: servidor, sobre la punta del pincho / forzar: function dke:raid/bs_warden
kill @e[type=minecraft:warden,tag=dke.rbw]
kill @e[type=minecraft:marker,tag=dke.rbmw]
summon minecraft:warden ~ ~ ~ {Tags:["dke.rboss","dke.rbw","dke.rbf"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Glowing:1b,DeathLootTable:"minecraft:empty",Rotation:[0.0f,0.0f]}
team join dke_rbw @e[type=minecraft:warden,tag=dke.rbw]
summon minecraft:marker ~ ~ ~ {Tags:["dke.rbm","dke.rbmw"]}
particle minecraft:sculk_soul ~ ~1.5 ~ 0.6 1 0.6 0.05 60 force @a[distance=..200]
particle minecraft:flash ~ ~1.5 ~ 0 0 0 0 1 force @a[distance=..200]
playsound minecraft:entity.warden.emerge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.9 0.4
playsound minecraft:entity.warden.heartbeat hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.8 0.4
