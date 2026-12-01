# Ultimate v172: RIO: fin del dibujo del rio: quita cursores; si venia de isl/done sigue con done_b (estanques, arboles, animales...), si no quita la carga de chunks / ejecutor: servidor / forzar: function dke:isl/rv_end
scoreboard players set $rv dke.isl 0
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.rvc]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.rvh]
execute if score $rvd dke.isl matches 1 run return run function dke:isl/done_b
execute unless score $st dke.isl matches 1.. in minecraft:the_end run forceload remove -144 -144 -1 143
execute unless score $st dke.isl matches 1.. in minecraft:the_end run forceload remove 0 -144 143 143
tellraw @a {"text":"Isla: rio listo","color":"aqua"}
