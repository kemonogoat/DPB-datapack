# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFFD9, blanco -> FF2E4D; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v108: efectos del dragon real durante DIVE COMBO segun su bosstime: subida (1001..1039), aviso + silbido (1040), caida (1040..1199) y anillo en el suelo cada 2 ticks. Ejecutor: dragon real. Forzar: /function dke:force/dive_combo
# DPB mod 1.0.33: sin estelas vanilla (dvx/trail_rise y trail_fall borradas). Ejecutor: dragon. Forzar: /function dke:force/dive_combo
execute if score @s trueEnding_bosstime matches 1040 run playsound dke:fx.dive.warn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score @s trueEnding_bosstime matches 1040 run playsound dke:fx.dive.fall hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
# DPB mod 1.0: el aura del dragon se intensifica durante el picado / forzar: /function dke:force/dive_combo
execute if score @s trueEnding_bosstime matches 1040 run dpbvfx auraboost @s 40
# DPB mod 1.0.2i: el aviso en el suelo es un anillo pixelado del mod bajo el dragon (sigue el relieve, emisivo, con shaders); sin polvo vanilla
execute if score @s trueEnding_bosstime matches 1001..1199 if score $dvm dke.sq matches 0 if score 5tick trueEnding_clock matches 1 run dpbvfx groundring @s 2effd9 10 8
