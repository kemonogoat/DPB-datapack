# B: marca el punto del jugador mas cercano (a la altura de su cuerpo) como objetivo de la picada
kill @e[type=minecraft:marker,tag=dke.mvg]
execute at @p[gamemode=!creative,gamemode=!spectator,predicate=dke:dragon_lair] run summon minecraft:marker ~ ~1.2 ~ {Tags:["dke.mvg"]}
execute unless entity @e[type=minecraft:marker,tag=dke.mvg,limit=1] run scoreboard players set $mvk dke.mv 0
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.7
playsound minecraft:entity.warden.sonic_charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.4
