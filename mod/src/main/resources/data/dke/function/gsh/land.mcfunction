# DPB mod 1.0.69: parte de GRAVITY-SHOCK (Prime)
# Ultimate v114: el jugador lanzado por GRAVITY-SHOCK toca el suelo: onda expansiva SOLO visual (los 8 primeros fotogramas de dvx/wave, radio 1,5 a 8) + sonido fx.gs.land + polvo. Una vez por jugador. Ejecutor: jugador. Forzar: /function dke:force/gravity_shock
tag @s add dke.gs.ld
playsound dke:fx.gs.land hostile @a[distance=..48] ~ ~ ~ 3 1
particle minecraft:flash ~ ~0.3 ~ 0 0 0 0 1 force @a[distance=..96]
particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~0.2 ~ 0.8 0.1 0.8 0 20 force @a[distance=..96]
particle minecraft:wax_off ~ ~0.5 ~ 0.8 0.3 0.8 0 8 force @a[distance=..96]
execute positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.dvsw","dke.dvsw_s","dke.dvsw_n"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.dvsw_n] dke.dva 0
tag @e[type=minecraft:marker,tag=dke.dvsw_n] remove dke.dvsw_n
