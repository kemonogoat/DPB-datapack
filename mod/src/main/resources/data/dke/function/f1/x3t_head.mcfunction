tp @s ^ ^ ^1
scoreboard players add @s dke.f1b 1
execute at @s positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:air run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["dke.f1fang"]}
execute at @s positioned ~-1.5 -64 ~-1.5 if entity @e[type=minecraft:marker,tag=dke.f1xet,dx=3,dy=400,dz=3,limit=1] run tag @s add dke.f1xr
execute if entity @s[tag=dke.f1xr] run scoreboard players add $xft dke.f1 1
execute if score $xft dke.f1 matches 6.. run kill @s
execute if score @s dke.f1b matches 150.. run kill @s
