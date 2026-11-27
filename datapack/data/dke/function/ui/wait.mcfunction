# ejecutor: marcador central con rotacion del eje
execute if score $n dke.ui matches 1 run function dke:ui/wait_1
execute if score $n dke.ui matches 2 run function dke:ui/wait_2
execute if score $n dke.ui matches 3.. run function dke:ui/wait_3
