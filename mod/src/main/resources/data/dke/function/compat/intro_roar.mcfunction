# Rugidos justo antes de empezar la fase 1: warden (rugido de cuando te encuentra) y wither (rugido normal)
execute as @e[type=minecraft:warden,tag=dke.intromob] at @s run playsound minecraft:entity.warden.roar hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 1
execute as @e[type=minecraft:wither,tag=dke.intromob] at @s run playsound minecraft:entity.wither.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.8
