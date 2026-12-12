# Ultimate v172: crea el wither quieto de la oleada 7 (500 HP, sin la carga de aparicion) y su marcador de seguimiento (dke.rbmt) / ejecutor: servidor, encima del pincho / forzar: function dke:raid/bs_wither
# DPB mod 1.0.20: sin particulas vanilla: la aparicion la dibuja el mod (explosion de su color, raid/bs_sum) / ejecutor: servidor / forzar: function dke:raid/bs_sum
kill @e[type=minecraft:wither,tag=dke.rbt]
kill @e[type=minecraft:marker,tag=dke.rbmt]
summon minecraft:wither ~ ~ ~ {Tags:["dke.rboss","dke.rbt","dke.rbf"],NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Glowing:1b,Invul:0,DeathLootTable:"minecraft:empty",Rotation:[0.0f,0.0f],attributes:[{id:"minecraft:generic.max_health",base:500.0d}],Health:500.0f}
team join dke_rbt @e[type=minecraft:wither,tag=dke.rbt]
summon minecraft:marker ~ ~ ~ {Tags:["dke.rbm","dke.rbmt"]}
playsound minecraft:entity.wither.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7 0.4
