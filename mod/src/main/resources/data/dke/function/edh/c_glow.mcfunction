# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v213: brillo de la obsidiana con el color $(c) de la lista (rojo, naranja, amarillo, verde, cian, azul, morado, rosa) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players operation $i dke.edh = @s dke.edhi
$execute as @e[type=minecraft:block_display,tag=dke.edh.d] if score @s dke.edhi = $i dke.edh run data modify entity @s glow_color_override set from storage dke:edh gc[$(c)]
execute as @e[type=minecraft:block_display,tag=dke.edh.d] if score @s dke.edhi = $i dke.edh run data modify entity @s Glowing set value 1b
