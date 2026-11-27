# anillo que sube 1 bloque/tick durante 60 ticks (de la base a la cima del cubo), dibujando las 4 paredes
scoreboard players add @s dke.fi 1
function dke:fi/ring
tp @s ~ ~1 ~
execute if score @s dke.fi matches 65.. run kill @s
