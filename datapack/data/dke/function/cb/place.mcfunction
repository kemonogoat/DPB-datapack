# ejecutor: Chimera/clon/marcador. Altura $(h) bloques sobre el suelo, siguiendo el relieve pero acotado a y=56..66 (las torres de obsidiana y el vacio no la hacen saltar)
execute positioned over motion_blocking_no_leaves run tp @s ~ ~ ~
execute if entity @s[y=66,dy=500] run tp @s ~ 66 ~
execute unless entity @s[y=56,dy=500] run tp @s ~ 64 ~
$execute at @s run tp @s ~ ~$(h) ~
