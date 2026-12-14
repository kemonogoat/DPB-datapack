# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: proyectil de hielo (marcador) ya detenido en el aire, en su posicion, global cada tick (cr/ib_ball). Los disparos son instantaneos (cr/ib_go): tramo 1 hasta el jugador + 10 bloques, se detiene 1 s en una esfera de particulas y vuelve a dispararse hacia el jugador (tramo 2) y desaparece
scoreboard players add @s dke.cpd 1
execute if score @s dke.cpd matches 400.. run return run kill @s
execute if entity @s[tag=dke.cr.ibb] run function dke:cr/ib_ball
