# MOVIMIENTO BASE de Chimera Blaze (como las cremas del Trilinear Bouncing): linea recta en 3D a velocidad constante, rebotando en una caja de +-70 en X/Z y de Y 60 a Y 110. Va por tp con NoAI, asi atraviesa bloques. Mientras rebota ataca con una variante de blaze al azar (at_*), 1 s de pausa entre rafagas.
execute unless score $bi dke.cb matches 1 run function dke:cb/bb_init
function dke:cb/bb_tick
execute if score $aph dke.cb matches 0 run function dke:cb/at_pick
execute if score $aph dke.cb matches 1 run function dke:cb/at_wait
execute if score $aph dke.cb matches 2 run function dke:cb/at_rest
scoreboard players add $t dke.cb 1
