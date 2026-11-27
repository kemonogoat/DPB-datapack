particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force @a[distance=..110]
scoreboard players add $cl dke.p1s 1
execute if score $cl dke.p1s matches ..70 positioned ~ ~-1 ~ if block ~ ~ ~ #dke:omt_pass run function dke:p1s/cube_line
