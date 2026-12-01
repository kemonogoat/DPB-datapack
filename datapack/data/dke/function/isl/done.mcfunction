# Ultimate v169: ISLA JARDIN: fin del cambio: guarda el estado ($gr 1 pasto / 0 end stone), estanques (lana -> agua al volver el pasto) y, si $first = 1, arboles, ranas y animales; si $up = 1 (mundo de v164) gallinas y ranas del estanque nuevo / ejecutor: servidor / forzar: function dke:isl/done (v167: termina tambien el reinicio, $rs 0) (v169: postes y bancos nuevos con $first o vueltos a poner; raices con $first)
# Ultimate v172: antes del resto se dibuja el RIO (pasto: rio nuevo con $first o si no hay; end stone: se quita) y al acabar sigue isl/done_b / ejecutor: servidor / forzar: function dke:isl/done
scoreboard players set $st dke.isl 0
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.sw]
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.lc]
execute if score $md dke.isl matches 2 run scoreboard players set $gr dke.isl 0
execute if score $md dke.isl matches 1 run scoreboard players set $gr dke.isl 1
execute if score $md dke.isl matches 1 if score $first dke.isl matches 1 run function dke:isl/rv_pick
execute if score $md dke.isl matches 1 unless score $rvok dke.isl matches 1 run function dke:isl/rv_pick
# Ultimate v173: aviso de fin en $rvdn (antes $rvd, que es la distancia del rio) / ejecutor: servidor / forzar: function dke:isl/done
scoreboard players set $rvdn dke.isl 1
execute if score $md dke.isl matches 1 run return run function dke:isl/rv_start {m:1}
execute if score $md dke.isl matches 2 if score $rvok dke.isl matches 1 run return run function dke:isl/rv_start {m:2}
function dke:isl/done_b
