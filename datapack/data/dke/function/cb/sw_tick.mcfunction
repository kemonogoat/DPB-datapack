# ejecutor: marcador de la onda expansiva (no hace dano ni sigue el suelo); radio en dke.cbw (decimas de bloque)
scoreboard players add @s dke.cbw 15
execute store result storage dke:cb s.r float 0.1 run scoreboard players get @s dke.cbw
function dke:cb/sw_ring with storage dke:cb s
execute if score @s dke.cbw matches 800.. run kill @s
