# Ultimate v169: ISLA JARDIN: decoracion nueva: 12 postes de luz y 10 bancos al azar dentro de los pilares (radio 14..56, sobre pasto, lejos de estanques y entre si); marcadores dke.isl.dc (dke.isl.lp poste, dke.isl.b0..b3 banco) / ejecutor: servidor (isl/done con $first) / forzar: function dke:isl/deco_new
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.dc]
scoreboard players set #ok dke.isl 0
scoreboard players set #i dke.isl 80
data modify storage dke:isl d.k set value "lp"
function dke:isl/dc_loop
scoreboard players set #ok dke.isl 2
scoreboard players set #i dke.isl 100
data modify storage dke:isl d.k set value "bn"
function dke:isl/dc_loop
