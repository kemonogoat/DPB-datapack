# elige una variante al azar (fuego, hielo, blast, sonic, fang, spark, necro, mine; sin guardian ni life steal), distinta de la anterior, y lanza su rafaga completa (con su carga y tiempos propios) mientras rebota
function dke:cb/pick_v
execute if score $vx dke.cb = $alv dke.cb run return run function dke:cb/at_pick
scoreboard players operation $alv dke.cb = $vx dke.cb
# Ultimate v220: la variante de fuego (0) es ahora el ataque FIRE (dke:cbf/begin); forzar: /function dke:force/chimera_fire
execute if score $vx dke.cb matches 0 run return run function dke:cbf/begin
scoreboard players operation $bv dke.cb = $vx dke.cb
scoreboard players set $bn dke.cb 6
execute if score $bv dke.cb matches 0 run scoreboard players set $bn dke.cb 12
execute if score $bv dke.cb matches 1 run scoreboard players set $bn dke.cb 16
execute if score $bv dke.cb matches 3 run scoreboard players set $bn dke.cb 1
execute if score $bv dke.cb matches 6 run scoreboard players set $bn dke.cb 3
execute if score $bv dke.cb matches 8 run scoreboard players set $bn dke.cb 2
execute if score $bv dke.cb matches 10 run scoreboard players set $bn dke.cb 1
scoreboard players set $bs dke.cb 0
scoreboard players set $bg dke.cb 3
scoreboard players set $gl dke.cb 1
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run function dke:cb/bstart
scoreboard players set $aph dke.cb 1
scoreboard players set $at dke.cb 0
