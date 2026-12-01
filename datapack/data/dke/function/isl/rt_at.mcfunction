# Ultimate v169: ISLA JARDIN: macro: busca desde y=1 hacia arriba la parte de abajo de la isla en el angulo a y radio r / ejecutor: servidor / forzar: function dke:isl/rt_at {a:0,r:110}
$execute in minecraft:the_end rotated $(a) 0 positioned 0 0 0 positioned ^ ^ ^$(r) align xz positioned ~ 1 ~ if loaded ~ ~ ~ run function dke:isl/rt_up
