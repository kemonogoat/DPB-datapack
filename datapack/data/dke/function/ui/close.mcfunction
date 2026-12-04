# Ultimate v120: anillo que se cierra sobre el punto de choque: radio 10 -> 2 durante 50 ticks (cada 2 ticks). Ejecutor: marcador dke.ui.c. Forzar: /function dke:force/ugly_impact
scoreboard players operation $cr dke.ui = $t dke.ui
scoreboard players set #6 dke.ui 6
scoreboard players operation $cr dke.ui /= #6 dke.ui
scoreboard players set $cr2 dke.ui 10
scoreboard players operation $cr2 dke.ui -= $cr dke.ui
execute if score $cr2 dke.ui matches ..1 run scoreboard players set $cr2 dke.ui 2
execute store result storage dke:ui fx.r int 1 run scoreboard players get $cr2 dke.ui
data modify storage dke:ui fx.c set value "[0.95,0.3,0.95]"
data modify storage dke:ui fx.s set value 1.6
function dke:vfx/gr with storage dke:ui fx
