# Velocidad de los rayos (beacons): ciclo de 70 s = 35 s sentido normal + 35 s sentido inverso.
# Cada bloque de 35 s: 0-10 s al 50 %, 10-30 s al 100 %, 30-35 s al 135 %.
scoreboard players add $hzt dke.f1 1
execute if score $hzt dke.f1 matches 1400.. run scoreboard players set $hzt dke.f1 0
scoreboard players operation $hz dke.f1 = $hzt dke.f1
scoreboard players operation $hz dke.f1 %= $700 dke.f1
scoreboard players set $hzm dke.f1 100
execute if score $hz dke.f1 matches 0..199 run scoreboard players set $hzm dke.f1 50
execute if score $hz dke.f1 matches 600..699 run scoreboard players set $hzm dke.f1 135
scoreboard players set $hzd dke.f1 1
execute if score $hzt dke.f1 matches 700.. run scoreboard players set $hzd dke.f1 -1
# incremento por tick en centesimas de grado: base (r1 +2, r2 -1,5, r3 +1 grados) x multiplicador x direccion
scoreboard players set $hi1 dke.f1 200
scoreboard players set $hi2 dke.f1 -150
scoreboard players set $hi3 dke.f1 100
# DPB mod 1.0.35: r4 -0,7 grados/tick / ejecutor: servidor / forzar: automatico en Chaos Prison
scoreboard players set $hi4 dke.f1 -70
scoreboard players operation $hi1 dke.f1 *= $hzm dke.f1
scoreboard players operation $hi2 dke.f1 *= $hzm dke.f1
scoreboard players operation $hi3 dke.f1 *= $hzm dke.f1
scoreboard players operation $hi4 dke.f1 *= $hzm dke.f1
scoreboard players operation $hi1 dke.f1 /= $100 dke.f1
scoreboard players operation $hi2 dke.f1 /= $100 dke.f1
scoreboard players operation $hi3 dke.f1 /= $100 dke.f1
scoreboard players operation $hi4 dke.f1 /= $100 dke.f1
scoreboard players operation $hi1 dke.f1 *= $hzd dke.f1
scoreboard players operation $hi2 dke.f1 *= $hzd dke.f1
scoreboard players operation $hi3 dke.f1 *= $hzd dke.f1
scoreboard players operation $hi4 dke.f1 *= $hzd dke.f1
