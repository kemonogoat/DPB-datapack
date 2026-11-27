# cada tick mientras el dragon con dke.sdv sube/carga (bosstime 1001..1040). Ejecutor: dragon.
particle minecraft:electric_spark ~ ~ ~ 4 2 4 0.2 6 force @a[distance=..128]
particle minecraft:end_rod ~ ~ ~ 3 1.5 3 0.05 2 force @a[distance=..128]
execute if score @s trueEnding_bosstime matches 1021 run playsound minecraft:entity.warden.sonic_charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1
# Ultimate v108: anillo de dust que se cierra alrededor del dragon (20 fotogramas) y chispas que crecen. Ejecutor: dragon. Forzar: /function dke:force/super_dive
execute if score @s trueEnding_bosstime matches 1001 run function dke:dvx/ring_0 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1003 run function dke:dvx/ring_1 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1005 run function dke:dvx/ring_2 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1007 run function dke:dvx/ring_3 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1009 run function dke:dvx/ring_4 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1011 run function dke:dvx/ring_5 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1013 run function dke:dvx/ring_6 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1015 run function dke:dvx/ring_7 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1017 run function dke:dvx/ring_8 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1019 run function dke:dvx/ring_9 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1021 run function dke:dvx/ring_10 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1023 run function dke:dvx/ring_11 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1025 run function dke:dvx/ring_12 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1027 run function dke:dvx/ring_13 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1029 run function dke:dvx/ring_14 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1031 run function dke:dvx/ring_15 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1033 run function dke:dvx/ring_16 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1035 run function dke:dvx/ring_17 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1037 run function dke:dvx/ring_18 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1039 run function dke:dvx/ring_19 with storage dke:dvx fx
execute if score @s trueEnding_bosstime matches 1021.. run particle minecraft:electric_spark ~ ~ ~ 3 1.5 3 0.4 8 force @a[distance=..128]
execute if score @s trueEnding_bosstime matches 1033.. run particle minecraft:end_rod ~ ~ ~ 1.5 1 1.5 0.15 6 force @a[distance=..128]
