# Ultimate v198: ataques nuevos del dragon a20-a25 (dke:cpn/*: shulkers, flechas, espadas del suelo, laser, huevo de creeper, bebe jinete) en la bolsa de Chaos Prison. Al acabar un ataque se borran sus piezas (cpn/clean). Ejecutor: dragon. Forzar: /function dke:force/cp/a<N>
# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: dragon. Forzar: /function dke:force/cp/a<N> o t<N>
scoreboard players set $a dke.f1 0
scoreboard players set $c dke.f1 40
kill @e[type=minecraft:marker,tag=dke.f1dmark]
tag @a remove dke.f1ds
kill @e[type=minecraft:marker,tag=dke.f1drm]
scoreboard players set $big dke.f1 0
kill @e[type=minecraft:marker,tag=dke.f1smk]
scoreboard players operation $tc dke.f1 = $tcv dke.f1
tag @a remove dke.f1xd
kill @e[type=minecraft:marker,tag=dke.f1xmd]
function dke:cpn/clean
