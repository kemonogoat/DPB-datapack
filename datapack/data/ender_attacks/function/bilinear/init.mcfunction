# ender_attacks:bilinear/init  (idempotente)
scoreboard objectives add ender_bil dummy
scoreboard objectives add ender_bil_imm dummy
scoreboard players set #per ender_bil 72
scoreboard players set #30 ender_bil 30
scoreboard players set #40 ender_bil 40
scoreboard players set #4 ender_bil 4
scoreboard players set #2 ender_bil 2
scoreboard players set #23 ender_bil 23
scoreboard players set #m1 ender_bil -1
scoreboard players set #100 ender_bil 100
# configuracion: #active = ticks activos tras el aviso (400 = 20 s) | #base_y = y del suelo del End donde se clavan los planos | #speed = velocidad de las cremas (centibloques/tick POR EJE; 170 = 1.7 b/tick = ~48 b/s en diagonal)
execute unless score #cfgver ender_bil matches 2 run function ender_attacks:bilinear/reset_cfg
