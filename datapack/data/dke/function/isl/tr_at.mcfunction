# Ultimate v163: ISLA JARDIN: macro: arbol f en el angulo a y radio r si el suelo es pasto / ejecutor: servidor / forzar: function dke:isl/tr_at {a:0,r:90,f:"minecraft:fancy_oak"}
$execute in minecraft:the_end rotated $(a) 0 positioned 0 0 0 positioned ^ ^ ^$(r) positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:grass_block if loaded ~ ~ ~ run place feature $(f) ~ ~ ~
