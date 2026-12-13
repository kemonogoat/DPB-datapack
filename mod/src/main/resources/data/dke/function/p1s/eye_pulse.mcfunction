# DPB mod 1.0.42: el ojo del final de Set of Fools late (escala 2,5 <-> 3, interpolada en 20 ticks) y lleva aura de orbe (OrbFx WISP, orbe 4 de "orb recurso 2": esfera teal con lenguas de energia que suben); k = intensidad del aura (macro) / ejecutor: ojo dke.p1star (en su posicion) / forzar: function dke:p1s/eye_pulse {k:1,s:2}
execute if score 20tick trueEnding_clock matches 1 run scoreboard players add $p1e dke.compat 1
execute if score $p1e dke.compat matches 2.. run scoreboard players set $p1e dke.compat 0
execute if score 20tick trueEnding_clock matches 1 if score $p1e dke.compat matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{scale:[2.5f,2.5f,2.5f]}}
execute if score 20tick trueEnding_clock matches 1 if score $p1e dke.compat matches 1 run data merge entity @s {start_interpolation:0,interpolation_duration:20,transformation:{scale:[3f,3f,3f]}}
$execute if score 20tick trueEnding_clock matches 1 run dpbvfx orb p1eye wisp ~ ~ ~ 2CE0A8 $(s) 40 $(k)
