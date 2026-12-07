# Ultimate v108: efectos del dragon real durante DIVE COMBO segun su bosstime: subida (1001..1039), aviso + silbido (1040), caida (1040..1199) y anillo en el suelo cada 2 ticks. Ejecutor: dragon real. Forzar: /function dke:force/dive_combo
execute if score @s trueEnding_bosstime matches 1001..1039 run function dke:dvx/trail_rise with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1040 run playsound dke:fx.dive.warn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
execute if score @s trueEnding_bosstime matches 1040 run playsound dke:fx.dive.fall hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
# DPB mod 1.0: el aura del dragon se intensifica durante el picado / forzar: /function dke:force/dive_combo
execute if score @s trueEnding_bosstime matches 1040 run dpbvfx auraboost @s 40
execute if score @s trueEnding_bosstime matches 1040..1199 run function dke:dvx/trail_fall with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1001..1199 if score $dvm dke.sq matches 0 at @s positioned over motion_blocking run function dke:dvx/ring_sel
