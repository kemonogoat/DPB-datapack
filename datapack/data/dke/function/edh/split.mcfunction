# DPB mod 1.0.16: solo al chocar con un bloque (edh/w_wall); las 2 mitades salen por detras para no nacer dentro del muro / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v214: al romperse la rueda suelta 2 ojos de ender hacia los lados (edh/e_new); cada ojo rebota y forma la rueda siguiente (75 % / 25 %) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: la rueda que choca se rompe: la grande en 2 al 75 %, las del 75 % en 2 al 25 %, la pequena desaparece (maximo 7 ruedas); las hijas cargan y marcan igual / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
function dke:edh/split_fx
tag @s add dke.edh.x
execute if score @s dke.edhl matches 1 run scoreboard players set $l dke.edh 2
execute if score @s dke.edhl matches 1 at @s rotated as @s positioned ^1.5 ^ ^-2.5 rotated ~90 0 run function dke:edh/e_new
execute if score @s dke.edhl matches 1 at @s rotated as @s positioned ^-1.5 ^ ^-2.5 rotated ~-90 0 run function dke:edh/e_new
execute if score @s dke.edhl matches 2 run scoreboard players set $l dke.edh 3
execute if score @s dke.edhl matches 2 at @s rotated as @s positioned ^1 ^ ^-2 rotated ~90 0 run function dke:edh/e_new
execute if score @s dke.edhl matches 2 at @s rotated as @s positioned ^-1 ^ ^-2 rotated ~-90 0 run function dke:edh/e_new
