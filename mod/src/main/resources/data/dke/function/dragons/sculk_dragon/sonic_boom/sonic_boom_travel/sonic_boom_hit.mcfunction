particle minecraft:explosion ~ ~ ~ 0.5 0.5 0.5 0 20 normal
playsound entity.generic.explode block @a[predicate=dke:dragon_lair] ~ ~ ~ 1.4 1.2
function dke:sfx/sb8
execute as @a[distance=..4,predicate=dke:on_ground] run damage @s 7.0 minecraft:magic by @n[type=minecraft:ender_dragon,tag=dke.type.sculk]
scoreboard players reset @s dke.time