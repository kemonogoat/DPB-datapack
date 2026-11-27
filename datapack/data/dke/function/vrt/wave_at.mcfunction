# v88: onda vertical completa en el plano perpendicular al laser ($vq = yaw del plano mod 180: 0 N-S, 90 E-O, 45 y 135 diagonales). Si el laser va de norte a sur la onda sale de este a oeste. Ejecutor: posicion del centro.
execute if score $vq dke.vrt matches 0 run function dke:p2/vwave_f0
execute if score $vq dke.vrt matches 90 run function dke:p2/vwave_f1
execute if score $vq dke.vrt matches 45 run function dke:p2/vwave_f2
execute if score $vq dke.vrt matches 135 run function dke:p2/vwave_f3
