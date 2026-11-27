# Una mina en una de 8 posiciones fijas alrededor del centro (suelo por heightmap). Sin spreadplayers.
execute store result score $r dke.f1 run random value 1..8
execute if score $r dke.f1 matches 1 in minecraft:the_end positioned 25 0 0 positioned over motion_blocking_no_leaves run function dke:f1/mine_at
execute if score $r dke.f1 matches 2 in minecraft:the_end positioned -25 0 0 positioned over motion_blocking_no_leaves run function dke:f1/mine_at
execute if score $r dke.f1 matches 3 in minecraft:the_end positioned 0 0 25 positioned over motion_blocking_no_leaves run function dke:f1/mine_at
execute if score $r dke.f1 matches 4 in minecraft:the_end positioned 0 0 -25 positioned over motion_blocking_no_leaves run function dke:f1/mine_at
execute if score $r dke.f1 matches 5 in minecraft:the_end positioned 18 0 18 positioned over motion_blocking_no_leaves run function dke:f1/mine_at
execute if score $r dke.f1 matches 6 in minecraft:the_end positioned -18 0 -18 positioned over motion_blocking_no_leaves run function dke:f1/mine_at
execute if score $r dke.f1 matches 7 in minecraft:the_end positioned 18 0 -18 positioned over motion_blocking_no_leaves run function dke:f1/mine_at
execute if score $r dke.f1 matches 8 in minecraft:the_end positioned -18 0 18 positioned over motion_blocking_no_leaves run function dke:f1/mine_at
