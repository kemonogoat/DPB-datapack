# Ultimate v199: a11/a13 sin usar que no pueden salir solo porque una torre esta atacando ($ta) -> $wbig 1: el dragon espera y f1/towers no empieza otro ataque / ejecutor: dragon / forzar: automatico (f1/pick)
scoreboard players set $wbig dke.f1 0
execute unless score $pu11 dke.f1 matches 1.. unless score $pl dke.f1 matches 11 if score $ta dke.f1 matches 1.. if entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run scoreboard players set $wbig dke.f1 1
execute unless score $pu13 dke.f1 matches 1.. unless score $pl dke.f1 matches 13 if score $ta dke.f1 matches 1.. if entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run scoreboard players set $wbig dke.f1 1
