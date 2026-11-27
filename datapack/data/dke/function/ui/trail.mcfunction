# ejecutor: marcador central con rotacion del eje. Variante segun la repeticion
execute if score $n dke.ui matches 1 run function dke:ui/trail_1
execute if score $n dke.ui matches 2 run function dke:ui/trail_2
execute if score $n dke.ui matches 3.. run function dke:ui/trail_3
