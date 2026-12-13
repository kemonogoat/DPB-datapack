# Quita el barrier del aterrizaje elevado (al morir el dragon).
execute in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ barrier run setblock ~ ~-1 ~ air
