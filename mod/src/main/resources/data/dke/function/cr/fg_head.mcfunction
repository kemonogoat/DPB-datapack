# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: cabeza de la linea de fangs (marker dke.cr.fh), en su posicion. v61: 50 % mas rapida (1,5 bloques/tick = 2 sub-pasos de 0,75). Pegada al suelo; llega hasta el jugador (cualquiera en su columna) y sigue 13 bloques mas
function dke:cr/fg_hs
execute if entity @s[type=minecraft:marker] if score @s dke.cfs matches ..159 unless score @s dke.cfr matches 17.. at @s run function dke:cr/fg_hs
