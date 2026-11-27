# subida con dash: 14 ticks, ~25 bloques arriba
execute if score $mvt dke.mv matches 1 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.2
execute if score $mvt dke.mv matches 1 run playsound minecraft:entity.ender_dragon.flap hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.8
tp @e[type=minecraft:marker,tag=dke.mvp] ~ ~ ~
tp @s ^ ^1.8 ^0.7
particle minecraft:dragon_breath ~ ~ ~ 2 1 2 0.02 14 force @a[distance=..140]
execute if score $mvt dke.mv matches 14 if score $mvk dke.mv matches 50.. run function dke:mv/target
execute if score $mvt dke.mv matches 14 run scoreboard players set $mvs dke.mv 2
execute if score $mvt dke.mv matches 14 run scoreboard players set $mvt dke.mv 0
