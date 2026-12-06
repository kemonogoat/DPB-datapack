# Ultimate v220: fases de FIRE ($ph: 1 baja, 2 se entierra 4 s, 3 viaja bajo tierra, 4 sale a medio cuerpo, 5 dispara x4, 6 sale del todo, 7 orbita con la vara gigante) / ejecutor: global (cb/sm) / forzar: /function dke:force/chimera_fire
scoreboard players add $t dke.cbf 1
execute if score $ph dke.cbf matches 1 run function dke:cbf/p1
execute if score $ph dke.cbf matches 2 run function dke:cbf/p2
execute if score $ph dke.cbf matches 3 run function dke:cbf/p3
execute if score $ph dke.cbf matches 4 run function dke:cbf/p4
execute if score $ph dke.cbf matches 5 run function dke:cbf/p5
execute if score $ph dke.cbf matches 6 run function dke:cbf/p6
execute if score $ph dke.cbf matches 7 run function dke:cbf/p7
