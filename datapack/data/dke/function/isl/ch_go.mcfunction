# Ultimate v176: ISLA JARDIN: planta los cerezos de isl/cherry y suelta los chunks / ejecutor: servidor / forzar: function dke:isl/cherry
scoreboard players set #i dke.isl 20
function dke:isl/ch_loop
execute unless score $st dke.isl matches 1.. unless score $rv dke.isl matches 1 in minecraft:the_end run forceload remove -144 -144 -1 143
execute unless score $st dke.isl matches 1.. unless score $rv dke.isl matches 1 in minecraft:the_end run forceload remove 0 -144 143 143
tellraw @a {"text":"Isla: cerezos plantados","color":"light_purple"}
