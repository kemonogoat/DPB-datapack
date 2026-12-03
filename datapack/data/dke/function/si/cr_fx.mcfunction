# Ultimate v181: explosion de aparicion de cada cristal (sin romper bloques) / ejecutor: cristal / forzar: execute as @n[type=end_crystal] at @s run function dke:si/cr_fx
particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:flash ~ ~1 ~ 0 0 0 0 1 force
particle minecraft:dust{color:[1.0,0.3,0.95],scale:2.0} ~ ~1 ~ 2 2 2 0 60 force
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 16 0.8 0.5
