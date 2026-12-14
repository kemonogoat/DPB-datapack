# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v212: simula la caida del ojo (sube 0.2, gravedad 0.06, tope -1.5; centesimas) y cuenta los ticks $sn hasta llegar a la altura del suelo del jugador $ty (maximo 200) / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
scoreboard players add $sn dke.edh 1
scoreboard players operation $sy dke.edh += $sv dke.edh
scoreboard players remove $sv dke.edh 6
execute if score $sv dke.edh matches ..-151 run scoreboard players set $sv dke.edh -150
execute if score $sn dke.edh matches 200.. run return 0
execute if score $sv dke.edh matches ..-1 if score $sy dke.edh <= $ty dke.edh run return 0
function dke:edh/e_sim
