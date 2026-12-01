# Ultimate v177: INVOCACION DE CRISTALES: terminaron los pilares: la espiral y las lineas desaparecen / ejecutor: servidor (mod: DPBHooks.end) / forzar: function dke:sm/end
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.smc] at @s run particle minecraft:end_rod ~ ~ ~ 2 0.5 2 0.3 80 force
function dke:sm/kill
scoreboard players set $sm dke.sm 0
