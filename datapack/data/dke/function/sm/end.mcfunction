# Ultimate v177: INVOCACION DE CRISTALES: terminaron los pilares: la espiral y las lineas desaparecen / ejecutor: servidor (mod: DPBHooks.end) / forzar: function dke:sm/end
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.smc] at @s run particle minecraft:dust{color:[0.7,0.6,1.0],scale:1.5} ~ ~ ~ 6 0.5 6 0 120 force
function dke:sm/kill
scoreboard players set $sm dke.sm 0
