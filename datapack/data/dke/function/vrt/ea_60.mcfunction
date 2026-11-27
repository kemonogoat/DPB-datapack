# t=60 (3.0 s exactos): FRAME 4 listo -> dispara el hook #end_magic:eye_ready
execute unless score $act dke.ds matches 1 run playsound minecraft:block.beacon.activate master @a ~ ~ ~ 2.8 2.0
execute if score $act dke.ds matches 1 run playsound minecraft:block.beacon.activate master @a ~ ~ ~ 2.1 2.0
execute if predicate dke:chance40 unless score $act dke.ds matches 1 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.4 0.6
execute if predicate dke:chance40 if score $act dke.ds matches 1 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.05 0.6
execute unless score $act dke.ds matches 1 run playsound minecraft:block.end_portal_frame.fill master @a ~ ~ ~ 2.1 0.5
execute if score $act dke.ds matches 1 run playsound minecraft:block.end_portal_frame.fill master @a ~ ~ ~ 1.575 0.5
execute unless score $act dke.ds matches 1 run playsound minecraft:entity.evoker.cast_spell master @a ~ ~ ~ 2.1 0.5
execute if score $act dke.ds matches 1 run playsound minecraft:entity.evoker.cast_spell master @a ~ ~ ~ 1.575 0.5
execute unless score $act dke.ds matches 1 run playsound minecraft:entity.wither.spawn master @a ~ ~ ~ 2.8 0.9
execute if score $act dke.ds matches 1 run playsound minecraft:entity.wither.spawn master @a ~ ~ ~ 2.1 0.9
execute unless score $act dke.ds matches 1 run playsound minecraft:entity.lightning_bolt.thunder master @a ~ ~ ~ 2.8 0.6
execute if score $act dke.ds matches 1 run playsound minecraft:entity.lightning_bolt.thunder master @a ~ ~ ~ 2.1 0.6
execute unless score $act dke.ds matches 1 run playsound minecraft:block.end_portal.spawn master @a ~ ~ ~ 2.1 0.5
execute if score $act dke.ds matches 1 run playsound minecraft:block.end_portal.spawn master @a ~ ~ ~ 1.575 0.5
execute if predicate dke:chance40 unless score $act dke.ds matches 1 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.4 0.5
execute if predicate dke:chance40 if score $act dke.ds matches 1 run playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1.05 0.5
function dke:vrt/ea_f4
function dke:vrt/ea_g4
particle minecraft:end_rod ^8 ^ ^ 0 0 0 0 1 force
particle minecraft:end_rod ^7.91 ^1.16 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^7.66 ^2.3 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^7.24 ^3.4 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^6.67 ^4.41 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^5.96 ^5.34 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^5.12 ^6.15 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^4.17 ^6.83 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^3.13 ^7.36 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^2.02 ^7.74 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^0.87 ^7.95 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-0.29 ^7.99 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-1.45 ^7.87 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-2.58 ^7.57 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-3.66 ^7.11 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-4.65 ^6.51 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-5.55 ^5.76 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-6.33 ^4.89 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-6.98 ^3.92 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-7.47 ^2.86 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-7.81 ^1.74 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-7.98 ^0.58 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-7.98 ^-0.58 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-7.81 ^-1.74 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-7.47 ^-2.86 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-6.98 ^-3.92 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-6.33 ^-4.89 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-5.55 ^-5.76 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-4.65 ^-6.51 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-3.66 ^-7.11 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-2.58 ^-7.57 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-1.45 ^-7.87 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^-0.29 ^-7.99 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^0.87 ^-7.95 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^2.02 ^-7.74 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^3.13 ^-7.36 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^4.17 ^-6.83 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^5.12 ^-6.15 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^5.96 ^-5.34 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^6.67 ^-4.41 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^7.24 ^-3.4 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^7.66 ^-2.3 ^ 0 0 0 0 1 force
particle minecraft:end_rod ^7.91 ^-1.16 ^ 0 0 0 0 1 force
