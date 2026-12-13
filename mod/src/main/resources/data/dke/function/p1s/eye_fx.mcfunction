# DPB mod 1.0.42: + latido y aura de orbe que crece (p1s/eye_pulse) / ejecutor: ojo dke.p1star / forzar: automatico (s3)
# DPB mod 1.0.34: efectos del ojo durante la intro con VFX (AttackLines eye: absorbe; desde el tick 190 tambien rayos) en vez de
# particulas vanilla; anillo cada 20 ticks / ejecutor: ojo dke.p1star / forzar: automatico (s3)
execute if score 10tick trueEnding_clock matches 1 if score $p1i dke.p1s matches ..189 run dpbvfx lines eye ~ ~ ~ 1.3 1 9e1cf2 14
execute if score $p1i dke.p1s matches ..189 run function dke:p1s/eye_pulse {k:0.8,s:2}
execute if score $p1i dke.p1s matches 190.. run function dke:p1s/eye_pulse {k:1,s:2.6}
execute if score 10tick trueEnding_clock matches 1 if score $p1i dke.p1s matches 190.. run dpbvfx lines eye ~ ~ ~ 1.6 2 9e1cf2 14
scoreboard players operation #m dke.p1s = $p1i dke.p1s
scoreboard players operation #m dke.p1s %= $20 dke.p1s
execute if score #m dke.p1s matches 0 run function dke:p1s/eye_ring
