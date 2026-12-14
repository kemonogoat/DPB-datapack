# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
scoreboard players operation $k dke.ebl = @s dke.ebl
execute as @e[type=minecraft:marker,tag=dke.ebl.c] if score @s dke.ebl = $k dke.ebl run tp @s ~ ~ ~
