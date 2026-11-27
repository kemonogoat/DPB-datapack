# v252: ESPIRAL cerrada (~6 vueltas, 8 bloques entre vueltas). Global, cada tick con $kind=1. 3 subpasos por tick (para que la linea no tenga huecos): cada subpaso gira 5,1 grados (uno +, el otro -) y crece el radio 0,11 bloques; total 15,3 grados y 0,33 bloques por tick (140 ticks = 5,95 vueltas, radio ~46)
function dke:ds/spiral_sub
function dke:ds/spiral_sub
function dke:ds/spiral_sub
execute as @e[type=minecraft:marker,tag=dke.ds.spi,tag=!dke.ds.done] at @s run function dke:ds/impact
execute if score $r dke.ds matches 4800.. run tag @e[type=minecraft:marker,tag=dke.ds.spi] add dke.ds.done
