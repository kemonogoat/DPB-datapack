# Sustituto de /rotate (1.21.2+) para display entities montadas (hats). Macro: d = grados*100
scoreboard players set #36000 dke.compat 36000
execute store result score #t dke.compat run data get entity @s Rotation[0] 100
$scoreboard players add #t dke.compat $(d)
scoreboard players operation #t dke.compat %= #36000 dke.compat
execute store result entity @s Rotation[0] float 0.01 run scoreboard players get #t dke.compat
data modify entity @s Rotation[1] set value 0f
