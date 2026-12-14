# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Ejecutor: dragon real de fase 2 (quieto). $gpm = probabilidad por tick en milesimas (v98 test: 50 = 5 % por tick, casi inmediato; version rara original: 3 = 0,3 %).
execute store result score $gr dke.gs run random value 1..1000
execute if score $gr dke.gs <= $gpm dke.gs run function dke:gsh/start
