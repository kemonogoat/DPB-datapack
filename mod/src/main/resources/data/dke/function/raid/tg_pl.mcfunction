tag @s add dke.tgp
scoreboard players operation $me dke.raid = @s dke.raid
execute as @e[tag=dke.raider] if score @s dke.raid = $me dke.raid run damage @s 0.01 minecraft:generic by @a[tag=dke.tgp,limit=1]
tag @s remove dke.tgp
