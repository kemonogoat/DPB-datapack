# Ultimate v166: ISLA JARDIN: 2 estanques de 9x7 (2 de agua) con borde de pasto y nenufares: (26, 18) marcador dke.isl.p1 y (-30, -22) marcador dke.isl.p2 (ambos dke.isl.pd, en el nivel del agua) / ejecutor: servidor / forzar: function dke:isl/pond
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.pd]
execute in minecraft:the_end positioned 26 0 18 positioned over motion_blocking_no_leaves run function dke:isl/pond_at
execute in minecraft:the_end run tag @e[type=minecraft:marker,tag=dke.isl.new] add dke.isl.p1
execute in minecraft:the_end run tag @e[type=minecraft:marker,tag=dke.isl.new] remove dke.isl.new
execute in minecraft:the_end positioned -30 0 -22 positioned over motion_blocking_no_leaves run function dke:isl/pond_at
execute in minecraft:the_end run tag @e[type=minecraft:marker,tag=dke.isl.new] add dke.isl.p2
execute in minecraft:the_end run tag @e[type=minecraft:marker,tag=dke.isl.new] remove dke.isl.new
