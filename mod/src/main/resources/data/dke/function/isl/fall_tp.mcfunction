# Ultimate v165: PROTECCION DE CAIDA: macro: lleva al jugador al angulo a y radio r, 10 bloques sobre el suelo, con particulas y sonido / ejecutor: jugador / forzar: function dke:isl/fall_tp {a:0,r:30}
particle minecraft:reverse_portal ~ ~1 ~ 0.4 0.8 0.4 0.1 40 force
$execute in minecraft:the_end rotated $(a) 0 positioned 0 0 0 positioned ^ ^ ^$(r) positioned over motion_blocking run tp @s ~ ~10 ~
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.4 0.8 0.4 0.3 60 force
execute at @s run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 1 0.8
