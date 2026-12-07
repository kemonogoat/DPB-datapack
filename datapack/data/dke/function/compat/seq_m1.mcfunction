# DPB 1.0: huevo -> shulker (el mob de la punta, el que se golpea para saltar el dialogo, es siempre un shulker y ya no cambia de forma)
execute as @e[tag=dke.seqmob] at @s run particle minecraft:poof ~ ~0.5 ~ 0.3 0.5 0.3 0.05 25 force
kill @e[tag=dke.seqmob]
execute as @e[type=minecraft:marker,tag=dke.seqpos,limit=1] at @s run setblock ~ ~ ~ minecraft:air
execute as @e[type=minecraft:marker,tag=dke.seqpos,limit=1] at @s align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:shulker ~ ~ ~ {NoAI:1b,Silent:1b,PersistenceRequired:1b,Tags:["dke.seqmob"],attributes:[{id:"minecraft:generic.max_health",base:1024d}],Health:1024f}
execute as @e[type=minecraft:marker,tag=dke.seqpos,limit=1] at @s run particle minecraft:portal ~ ~ ~ 0.4 0.6 0.4 0.5 60 force
execute as @e[type=minecraft:marker,tag=dke.seqpos,limit=1] at @s run playsound minecraft:entity.enderman.teleport hostile @a[distance=..128] ~ ~ ~ 3 1.2
