# forzar TORRE: arco con Poder 5 y Empuje 2 (v336). Solo con el ciclo f1 activo (Set of Fools / Chaos Prison) y algun cristal con torre
execute unless score $init dke.f1 matches 1 run return run tellraw @s {"text":"El ciclo de torres no esta activo (solo en Set of Fools / Chaos Prison).","color":"red"}
execute unless entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run return run tellraw @s {"text":"No hay cristales de torre activos.","color":"red"}
function dke:f1/tower_end
tag @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,sort=random,limit=1] add dke.f1tower
scoreboard players set $ta dke.f1 30
scoreboard players set $tt dke.f1 0
