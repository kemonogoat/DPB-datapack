# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: humo y chispas grises del mod cada 3 bloques de la linea; ejecutor: cabeza de la linea de colmillos / forzar: Crystal Raid o Chimera
# sub-paso de fg_head (0,75 bloques)
tp @s ^ ^ ^0.75
execute at @s positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:air run summon illagerinvasion:invoker_fangs ~ ~ ~ {Warmup:0,Tags:["dke.cr.fang"]}
scoreboard players operation $fgk dke.cr = @s dke.cfs
scoreboard players operation $fgk dke.cr %= $4 dke.cr
execute if score $fgk dke.cr matches 0 at @s positioned over motion_blocking_no_leaves run function dke:dv/c {c:"smoke ~ ~0.2 ~ 3c3c3c 1.2 2 20"}
execute if score $fgk dke.cr matches 0 at @s positioned over motion_blocking_no_leaves run function dke:dv/c {c:"sparks ~ ~0.2 ~ 9a9a9a 4 0.25 10"}
scoreboard players add @s dke.cfs 1
execute at @s positioned ~-1.5 -64 ~-1.5 if entity @a[gamemode=!spectator,dx=3,dy=400,dz=3,limit=1] run tag @s add dke.cr.fr
execute if entity @s[tag=dke.cr.fr] run scoreboard players add @s dke.cfr 1
execute if score @s dke.cfr matches 17.. run kill @s
execute if score @s dke.cfs matches 160.. run kill @s
