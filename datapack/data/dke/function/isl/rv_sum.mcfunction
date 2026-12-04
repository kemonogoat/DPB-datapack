# Ultimate v172: RIO: macro a, d: cursor del rio (marcador dke.isl.rvc girado a grados, en el inicio de la linea: 150 bloques atras, d al lado) / ejecutor: servidor / forzar: function dke:isl/rv_sum {a:30,d:20}
$execute in minecraft:the_end run summon minecraft:marker 0.5 64 0.5 {Tags:["dke.isl.rvc"],Rotation:[$(a).0f,0.0f]}
$execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.isl.rvc] at @s run tp @s ^$(d) ^ ^-150
