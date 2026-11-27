# Onda expansiva vertical COMPLETA (dive-V entero, no solo la mitad): plano al azar entre N-S, E-O y las dos diagonales. Ejecutor: posicion del centro. Las ondas las mueve p2/tick (vwave_tick).
execute store result score $vp dke.vw run random value 0..3
execute if score $vp dke.vw matches 0 run function dke:p2/vwave_f0
execute if score $vp dke.vw matches 1 run function dke:p2/vwave_f1
execute if score $vp dke.vw matches 2 run function dke:p2/vwave_f2
execute if score $vp dke.vw matches 3 run function dke:p2/vwave_f3
