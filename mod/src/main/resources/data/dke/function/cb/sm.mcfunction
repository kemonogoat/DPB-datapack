# Ultimate v217: MOVIMIENTO BASE de Chimera Blaze = mod DPB AI (vuelo libre con inercia alrededor del jugador objetivo, caja +-70 X/Z, Y 60-110, atraviesa bloques). Aqui solo cambia la velocidad (vs_tick) y ataca con una variante al azar (at_*), 1 s de pausa entre rafagas. Ejecutor: global. Forzar: /function dke:force/chimera_blaze
execute unless score $bi dke.cb matches 1 run function dke:cb/bb_init
function dke:cb/vs_tick
# Ultimate v220: fases del ataque FIRE (dke:cbf/tick)
execute if score $ph dke.cbf matches 1.. run function dke:cbf/tick
execute if score $aph dke.cb matches 0 run function dke:cb/at_pick
execute if score $aph dke.cb matches 1 run function dke:cb/at_wait
execute if score $aph dke.cb matches 2 run function dke:cb/at_rest
scoreboard players add $t dke.cb 1
