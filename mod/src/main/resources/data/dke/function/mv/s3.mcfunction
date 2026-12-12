# B: arrastre a ras de suelo (22 ticks a 2 bloques/tick, rumbo horizontal), empujando y dañando
tp @e[type=minecraft:marker,tag=dke.mvp] ~ ~ ~
tp @s ^ ^ ^2.0
particle minecraft:explosion ~ ~-1 ~ 3 0.5 3 0 2 force @a[distance=..140]
particle minecraft:campfire_cosy_smoke ~ ~-1 ~ 3 0.3 3 0.05 6 force @a[distance=..140]
execute if score $mvt dke.mv matches 1 run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.7
function dke:mv/hit
execute if score $mvt dke.mv matches 22 run scoreboard players set $mvs dke.mv 4
execute if score $mvt dke.mv matches 22 run scoreboard players set $mvt dke.mv 0
