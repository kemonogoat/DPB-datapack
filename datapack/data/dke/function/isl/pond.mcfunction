# Ultimate v163: ISLA JARDIN: estanque de 9x7 (2 de agua) con borde de pasto y nenufares en (26, suelo, 18); marcador dke.isl.pd en el nivel del agua / ejecutor: servidor / forzar: function dke:isl/pond
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.pd]
execute in minecraft:the_end positioned 26 0 18 positioned over motion_blocking_no_leaves run function dke:isl/pond_at
