# Ultimate v211: EYE DASH: la rueda que choca se rompe: la grande en 2 al 75 %, las del 75 % en 2 al 25 %, la pequena desaparece (maximo 7 ruedas); las hijas cargan y marcan igual / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
function dke:edh/split_fx
tag @s add dke.edh.x
scoreboard players set $st dke.edh 2
execute if score @s dke.edhl matches 1 run scoreboard players set $l dke.edh 2
execute if score @s dke.edhl matches 1 at @s rotated as @s positioned ^1.6 ^-0.77 ^ run function dke:edh/mk
execute if score @s dke.edhl matches 1 at @s rotated as @s positioned ^-1.6 ^-0.77 ^ run function dke:edh/mk
execute if score @s dke.edhl matches 2 run scoreboard players set $l dke.edh 3
execute if score @s dke.edhl matches 2 at @s rotated as @s positioned ^0.9 ^-1.55 ^ run function dke:edh/mk
execute if score @s dke.edhl matches 2 at @s rotated as @s positioned ^-0.9 ^-1.55 ^ run function dke:edh/mk
