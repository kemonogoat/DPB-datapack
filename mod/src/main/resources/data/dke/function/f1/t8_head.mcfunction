# DPB mod 1.0.69: parte de FANG WAVE (torres)
tp @s ^ ^ ^1
execute at @s positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:air run summon minecraft:evoker_fangs ~ ~ ~ {Warmup:0,Tags:["dke.f1fang"]}
execute at @s positioned ~-1.5 -64 ~-1.5 if entity @e[type=minecraft:marker,tag=dke.f1fend,dx=3,dy=400,dz=3,limit=1] run tag @s add dke.f1fr
execute if entity @s[tag=dke.f1fr] run scoreboard players add $fe dke.f1 1
