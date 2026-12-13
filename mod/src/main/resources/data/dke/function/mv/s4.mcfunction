# salida: vuelve a subir (12 ticks) y termina
tp @e[type=minecraft:marker,tag=dke.mvp] ~ ~ ~
tp @s ^ ^1.4 ^0.9
execute if score $mvt dke.mv matches 1 run playsound minecraft:entity.ender_dragon.flap hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.9
execute if score $mvt dke.mv matches 12 run function dke:mv/finish
