# sub-paso de fg_head (0,75 bloques)
tp @s ^ ^ ^0.75
execute at @s positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:air run summon illagerinvasion:invoker_fangs ~ ~ ~ {Warmup:0,Tags:["dke.cr.fang"]}
scoreboard players add @s dke.cfs 1
execute at @s positioned ~-1.5 -64 ~-1.5 if entity @a[gamemode=!spectator,dx=3,dy=400,dz=3,limit=1] run tag @s add dke.cr.fr
execute if entity @s[tag=dke.cr.fr] run scoreboard players add @s dke.cfr 1
execute if score @s dke.cfr matches 17.. run kill @s
execute if score @s dke.cfs matches 160.. run kill @s
