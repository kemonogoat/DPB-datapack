# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# Ultimate v111: avanza todas las ondas de impacto (1 fotograma por tick, 16 fotogramas) y borra el marcador al terminar. Ejecutor: global (desde p2/sched si existe algun dke.dvsw). Forzar: /function dke:force/dive_combo
execute as @e[type=minecraft:marker,tag=dke.dvsw] at @s run function dke:dvx/wave_one
