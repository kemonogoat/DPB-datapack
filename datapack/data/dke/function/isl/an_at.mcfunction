# Ultimate v163: ISLA JARDIN: macro: animal e en el angulo a y radio r, sobre el suelo / ejecutor: servidor / forzar: function dke:isl/an_at {a:0,r:20,e:"minecraft:cow"}
$execute in minecraft:the_end rotated $(a) 0 positioned 0 0 0 positioned ^ ^ ^$(r) positioned over motion_blocking_no_leaves if loaded ~ ~ ~ run summon $(e) ~ ~ ~ {Tags:["dke.isl.an"],PersistenceRequired:1b}
