# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# ejecutor: brazo (marker en el CENTRO, ya girado este tick), en su posicion y rotacion. Desde el tick 102 aumenta el radio (centesimas de bloque) sin dejar de girar; luego coloca su beacon.
scoreboard players operation $mid dke.ev = @s dke.evid
scoreboard players operation @s dke.evr += @s dke.evs
scoreboard players operation $q dke.ev = @s dke.evr
scoreboard players operation $q dke.ev /= $100 dke.ev
scoreboard players operation $f dke.ev = @s dke.evr
scoreboard players operation $f dke.ev %= $100 dke.ev
scoreboard players operation $f dke.ev /= $10 dke.ev
execute as @e[type=minecraft:item_display,tag=dke.ev.b] if score @s dke.evid = $mid dke.ev run function dke:ev/b
# 20 s a 3 b/s: al llegar a 64 bloques (4 + 60) desaparece
execute if score @s dke.evr matches 6400.. run function dke:ev/arm_die
