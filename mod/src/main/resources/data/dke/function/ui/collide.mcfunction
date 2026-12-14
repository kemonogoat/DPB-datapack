# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# t=50: las espadas pasan de la espera al cruce. Sin dano de explosion: solo efectos; el dano (30) lo hace la hitbox de las hojas (col_hit) y el area aplica nauseas+debilidad
kill @e[type=minecraft:item_display,tag=dke.ui.sw]
execute as @e[type=minecraft:marker,tag=dke.ui.c] at @s rotated as @s run function dke:ui/col_pair
function dke:ui/impact
