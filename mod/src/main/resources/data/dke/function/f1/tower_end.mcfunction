# Ultimate v97: nuevo ataque de torre t31 CRISTAL LASER (dke:f1/t31, lc_*). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/t31
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: global. Forzar: /function dke:force/cp/a<N> o t<N>
scoreboard players set $ta dke.f1 0
scoreboard players operation $tc dke.f1 = $tcv dke.f1
tag @e[type=minecraft:end_crystal,tag=dke.f1tower] remove dke.f1tower
tag @a remove dke.f1ts
tag @a remove dke.f1t
kill @e[type=minecraft:marker,tag=dke.f1mark]
tag @e[type=minecraft:end_crystal] remove dke.firing
tag @e[type=minecraft:end_crystal] remove dke.charging
kill @e[type=minecraft:marker,tag=dke.f1rm]
kill @e[type=minecraft:marker,tag=dke.f1fh]
kill @e[type=minecraft:marker,tag=dke.f1fend]
kill @e[type=minecraft:marker,tag=dke.f1off]
kill @e[type=minecraft:marker,tag=dke.f1prm]
tag @a remove dke.f1xt
kill @e[type=minecraft:marker,tag=dke.f1xmt]
function dke:f1/lc_clean
