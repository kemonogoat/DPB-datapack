# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v211: EYE DASH: quita la rueda y sus 4 cuadrados / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players operation $i dke.edh = @s dke.edhi
execute as @e[type=minecraft:block_display,tag=dke.edh.d] if score @s dke.edhi = $i dke.edh run kill @s
kill @s
