summon minecraft:enderman ~ ~ ~ {PersistenceRequired:1b,AngerTime:1200,Tags:["dke.f1mob","dke.f1ne"]}
data modify entity @e[type=minecraft:enderman,tag=dke.f1ne,limit=1] AngryAt set from entity @s UUID
tag @e[type=minecraft:enderman,tag=dke.f1ne] remove dke.f1ne
