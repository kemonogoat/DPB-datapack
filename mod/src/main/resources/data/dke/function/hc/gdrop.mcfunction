# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# ejecutor: dragon. Suelta un ghast de GHASTMINE que dispara al instante (dke.gm = 339 -> el laser sale en el tick siguiente), inmortal
execute if entity @s[y=-64,dy=109] run summon minecraft:ghast ~ 40 ~ {NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b,Tags:["dke.gm","dke.hcg","dke.gm.im","dke.gm.new"],attributes:[{id:"minecraft:generic.max_health",base:30d}],Health:30f}
execute unless entity @s[y=-64,dy=109] run summon minecraft:ghast ~ ~-5 ~ {NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b,Tags:["dke.gm","dke.hcg","dke.gm.im","dke.gm.new"],attributes:[{id:"minecraft:generic.max_health",base:30d}],Health:30f}
scoreboard players set @e[type=minecraft:ghast,tag=dke.gm.new] dke.gm 339
scoreboard players set @e[type=minecraft:ghast,tag=dke.gm.new] dke.gmi 0
tag @e[type=minecraft:ghast,tag=dke.gm.new] remove dke.gm.new
