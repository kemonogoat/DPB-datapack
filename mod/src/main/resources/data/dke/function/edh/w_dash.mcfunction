# DPB mod 1.0.16: el doble de rapida (4 pasos de medio bloque por tick = 2 bloques); el rastro de fuego morado lo dibuja el mod (SPIN) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: carrera a 20 bloques/s (2 pasos de 0.5 por tick); a los 200 ticks se rompe / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
function dke:edh/w_step
# DPB mod 1.0.20: el doble de rapida otra vez: 8 pasos de medio bloque por tick (4 bloques) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
execute if score @s dke.edh matches 4 unless entity @s[tag=dke.edh.x] run function dke:edh/w_step
execute if score @s dke.edh matches 4 unless entity @s[tag=dke.edh.x] run function dke:edh/w_step
execute if score @s dke.edh matches 4 unless entity @s[tag=dke.edh.x] run function dke:edh/w_step
execute if score @s dke.edh matches 4 unless entity @s[tag=dke.edh.x] run function dke:edh/w_step
execute if score @s dke.edh matches 4 unless entity @s[tag=dke.edh.x] run function dke:edh/w_step
execute if score @s dke.edh matches 4 unless entity @s[tag=dke.edh.x] run function dke:edh/w_step
execute if score @s dke.edh matches 4 unless entity @s[tag=dke.edh.x] run function dke:edh/w_step
execute at @s run particle minecraft:dust{color:[0.6,0.25,1.0],scale:1.4} ~ ~-1 ~ 0.5 0.3 0.5 0.2 4 force @a[distance=..96]
execute if score @s dke.edht matches 200.. run function dke:edh/split_fx
execute if score @s dke.edht matches 200.. run tag @s add dke.edh.x
