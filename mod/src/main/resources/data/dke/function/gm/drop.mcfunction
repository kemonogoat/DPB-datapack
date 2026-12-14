# DPB mod 1.0.69: parte de GHASTMINE (Prime)
# suelta un ghast bajo el dragon (misma X,Z que el dragon; Y = 5 bajo el dragon pero nunca por debajo de 40). Silent: los ghasts no hacen ruido hasta que van a disparar. NoAI: quedan flotando.
execute if entity @s[y=-64,dy=109] run summon minecraft:ghast ~ 40 ~ {NoAI:1b,Silent:1b,PersistenceRequired:1b,Tags:["dke.gm","dke.gm.new"],attributes:[{id:"minecraft:generic.max_health",base:30d}],Health:30f}
execute unless entity @s[y=-64,dy=109] run summon minecraft:ghast ~ ~-5 ~ {NoAI:1b,Silent:1b,PersistenceRequired:1b,Tags:["dke.gm","dke.gm.new"],attributes:[{id:"minecraft:generic.max_health",base:30d}],Health:30f}
scoreboard players set @e[type=minecraft:ghast,tag=dke.gm.new] dke.gm 0
scoreboard players operation @e[type=minecraft:ghast,tag=dke.gm.new] dke.gmi = $gi dke.gm
tag @e[type=minecraft:ghast,tag=dke.gm.new] remove dke.gm.new
