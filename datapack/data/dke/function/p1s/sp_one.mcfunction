# Ultimate v160: angulo y altura iniciales de un item de la espiral (un marcador temporal en el ojo mira al item) / ejecutor: item dke.p1orb / forzar: automatico (sp_init)
execute at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.p1s","dke.spm"]}
execute at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] facing entity @s feet run tp @e[type=minecraft:marker,tag=dke.spm,limit=1] ~ ~ ~ ~ 0
execute store result score @s dke.sxa run data get entity @e[type=minecraft:marker,tag=dke.spm,limit=1] Rotation[0]
kill @e[type=minecraft:marker,tag=dke.spm]
execute store result score @s dke.sxh run data get entity @s Pos[1] 100
execute store result score #ey dke.p1s run data get entity @e[type=minecraft:item_display,tag=dke.p1star,limit=1] Pos[1] 100
scoreboard players operation @s dke.sxh -= #ey dke.p1s
