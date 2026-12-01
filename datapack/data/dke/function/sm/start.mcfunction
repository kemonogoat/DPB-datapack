# Ultimate v177: INVOCACION DE CRISTALES: empieza: limpia lo anterior, 0 brazos, centro de la espiral sobre el pincho / ejecutor: servidor / forzar: function dke:sm/next {...}
function dke:sm/kill
scoreboard players set $sm dke.sm 1
scoreboard players set $sma dke.sm 0
scoreboard players set $smr dke.sm 0
execute in minecraft:the_end positioned 0.5 0 0.5 positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~4 ~ {Tags:["dke.sm","dke.smc"]}
