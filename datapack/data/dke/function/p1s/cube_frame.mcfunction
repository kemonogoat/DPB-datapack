scoreboard players set $cf dke.p1s 0
scoreboard players add $cn dke.p1s 1
execute if score $cn dke.p1s matches 3.. run scoreboard players set $cn dke.p1s 0
execute as @e[type=minecraft:marker,tag=dke.p1cube] at @s run function dke:p1s/cube_draw
