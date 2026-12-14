# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# cada tick mientras $va>=1 (desde p2/sched)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.ev.mark,limit=1] run return run function dke:ev/end
scoreboard players add $va dke.ev 1
execute if score $va dke.ev matches 20 as @e[type=minecraft:ender_dragon,tag=dke.ev.mark,limit=1] at @s run function dke:ev/throw
execute as @e[type=minecraft:item_display,tag=dke.ev.f] at @s run function dke:ev/fly
execute as @e[type=minecraft:marker,tag=dke.ev.c] at @s run function dke:ev/vtick
execute as @e[type=minecraft:marker,tag=dke.ev.sw] at @s run function dke:ev/sw_m
# los brazos giran en el centro del vortice (-1 grado/tick, como la hilera exterior de Chaos Prison) y de ahi alejan su beacon
execute as @e[type=minecraft:marker,tag=dke.ev.arm] at @s run tp @s ~ ~ ~ ~-1 ~
execute as @e[type=minecraft:marker,tag=dke.ev.arm] at @s run function dke:ev/arm
execute if score $va dke.ev matches 30.. if score $cyc dke.ev matches 1.. unless entity @e[tag=dke.ev,limit=1] run function dke:ev/end
execute if score $va dke.ev matches 2400.. run function dke:ev/end
