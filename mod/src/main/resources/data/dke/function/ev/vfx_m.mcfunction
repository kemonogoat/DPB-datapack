# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# Ultimate v116: dibuja el fotograma $(k) de la espiral y del circulo magico (ticks pares) y el $(c) del cierre (si 0..9). Ejecutor: marcador dke.ev.c. Forzar: /function dke:force/evolved_vortex
$function dke:ev/hx_$(k) with storage dke:ev fx
$execute if score $vc dke.ev matches 0..79 if score $vq dke.ev matches 0 run function dke:ev/mc_$(k) with storage dke:ev fx
$execute if score $vc dke.ev matches 0..79 if score $vq dke.ev matches 2 run function dke:ev/mc_$(k) with storage dke:ev fx
$execute if score $vc dke.ev matches 0..79 if score $vq dke.ev matches 4 run function dke:ev/mc_$(k) with storage dke:ev fx
$execute if score $vc dke.ev matches 0..79 if score $vq dke.ev matches 6 run function dke:ev/mc_$(k) with storage dke:ev fx
$execute if score $vc dke.ev matches 0..79 if score $vq dke.ev matches 8 run function dke:ev/mc_$(k) with storage dke:ev fx
$execute if score $vc dke.ev matches 0..79 if score $vq dke.ev matches 10 run function dke:ev/mc_$(k) with storage dke:ev fx
$execute if score $vc dke.ev matches 0..79 if score $vq dke.ev matches 12 run function dke:ev/mc_$(k) with storage dke:ev fx
$execute if score $vc dke.ev matches 0..79 if score $vq dke.ev matches 14 run function dke:ev/mc_$(k) with storage dke:ev fx
$execute if score $vc dke.ev matches 80..99 run function dke:ev/cl_$(c) with storage dke:ev fx
