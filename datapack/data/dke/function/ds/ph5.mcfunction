# pausa de 20 ticks entre el zig-zag y la espiral (sin marcas)
scoreboard players add $w dke.ds 1
execute if score $w dke.ds matches 20.. run function dke:ds/spiral_init
