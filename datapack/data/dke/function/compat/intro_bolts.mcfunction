# Empieza la fase 1: rayo SOLO sobre el warden y el wither de la intro (v53: ya no caen rayos sobre las torres, las destruian)
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.6
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.6
execute as @e[type=minecraft:warden,tag=dke.intromob] at @s run summon minecraft:lightning_bolt ~ ~ ~
execute as @e[type=minecraft:wither,tag=dke.intromob] at @s run summon minecraft:lightning_bolt ~ ~ ~
