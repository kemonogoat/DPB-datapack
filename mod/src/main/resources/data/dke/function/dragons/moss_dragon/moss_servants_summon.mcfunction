scoreboard players reset @s dke.time
tag @s remove dke.charging
playsound minecraft:entity.ravager.attack hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3.5 0.65
playsound minecraft:entity.frog.death hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3.5 0.65
particle minecraft:falling_spore_blossom ~ ~2 ~ 1.5 1.5 1.5 0.1 25 force
particle minecraft:dust{color:[0.31,0.6,0.15],scale:1.0} ~ ~2 ~ 1.5 1.5 1.5 0.05 12 force
execute at @a[predicate=dke:dragon_lair,gamemode=!creative,gamemode=!spectator,limit=3,sort=random] run function dke:spawns/summon_moss_servants