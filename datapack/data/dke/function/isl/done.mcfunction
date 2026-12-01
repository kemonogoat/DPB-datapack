# Ultimate v169: ISLA JARDIN: fin del cambio: guarda el estado ($gr 1 pasto / 0 end stone), estanques (lana -> agua al volver el pasto) y, si $first = 1, arboles, ranas y animales; si $up = 1 (mundo de v164) gallinas y ranas del estanque nuevo / ejecutor: servidor / forzar: function dke:isl/done (v167: termina tambien el reinicio, $rs 0) (v169: postes y bancos nuevos con $first o vueltos a poner; raices con $first)
scoreboard players set $st dke.isl 0
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.sw]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.lc]
execute if score $md dke.isl matches 2 run scoreboard players set $gr dke.isl 0
execute if score $md dke.isl matches 1 run scoreboard players set $gr dke.isl 1
execute if score $md dke.isl matches 1 run function dke:isl/pond
execute if score $md dke.isl matches 1 if score $first dke.isl matches 1 run function dke:isl/deco_new
execute if score $md dke.isl matches 1 unless score $first dke.isl matches 1 run function dke:isl/deco_build
execute if score $md dke.isl matches 1 if score $first dke.isl matches 1 run function dke:isl/trees
execute if score $md dke.isl matches 1 if score $first dke.isl matches 1 run function dke:isl/roots
execute if score $md dke.isl matches 1 if score $first dke.isl matches 1 run function dke:isl/animals
execute if score $md dke.isl matches 1 if score $up dke.isl matches 1 run function dke:isl/up166
scoreboard players set $first dke.isl 0
scoreboard players set $rs dke.isl 0
execute in minecraft:the_end run forceload remove -144 -144 -1 143
execute in minecraft:the_end run forceload remove 0 -144 143 143
