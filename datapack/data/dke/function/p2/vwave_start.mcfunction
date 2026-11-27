# Onda expansiva vertical del dive de la fase 2: plano al azar entre N-S, E-O y las dos diagonales (una onda por impacto)
execute store result score $vp dke.vw run random value 0..3
execute if score $vp dke.vw matches 0 run function dke:p2/vwave_0
execute if score $vp dke.vw matches 1 run function dke:p2/vwave_1
execute if score $vp dke.vw matches 2 run function dke:p2/vwave_2
execute if score $vp dke.vw matches 3 run function dke:p2/vwave_3
