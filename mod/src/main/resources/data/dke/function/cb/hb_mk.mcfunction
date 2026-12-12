# ejecutor: marcador de cristal, en su posicion (donde iria el cristal)
summon minecraft:blaze ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Glowing:1b,Invulnerable:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.cr.sh","dke.cb.hb","dke.cb.hbn"]}
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.hbn] dke.crv 11
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.hbn] dke.crw 0
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.hbn] dke.crs 0
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.hbn] dke.crn 0
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.hbn] dke.crhit 0
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.hbn] dke.crph 0
tag @e[type=minecraft:blaze,tag=dke.cb.hbn] remove dke.cb.hbn
