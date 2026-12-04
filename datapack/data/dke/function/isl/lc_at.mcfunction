# Ultimate v163: ISLA JARDIN: macro: marcador de zona de luz en el angulo a y radio r / ejecutor: servidor / forzar: function dke:isl/lc_at {a:0,r:30}
$execute in minecraft:the_end rotated $(a) 0 positioned 0 60 0 positioned ^ ^ ^$(r) run summon minecraft:marker ~ ~ ~ {Tags:["dke.isl.lc"]}
