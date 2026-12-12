# ejecutor: blaze 11 golpeado por un jugador
data modify entity @s Health set value 1000f
scoreboard players add @s dke.crhit 1
playsound minecraft:entity.blaze.hurt hostile @a[distance=..80] ~ ~ ~ 2 1
particle minecraft:flame ~ ~0.9 ~ 0.4 0.5 0.4 0.08 20 force
execute if score @s dke.crhit matches 20.. run function dke:cb/hb_die
