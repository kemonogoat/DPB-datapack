# ender_attacks:trilinear/init  (idempotente)
scoreboard objectives add ender_tri dummy
scoreboard objectives add ender_tri_imm dummy
scoreboard objectives add ender_tri_push dummy
scoreboard players set #per ender_tri 90
scoreboard players set #30 ender_tri 30
scoreboard players set #40 ender_tri 40
scoreboard players set #4 ender_tri 4
scoreboard players set #2 ender_tri 2
scoreboard players set #80 ender_tri 80
scoreboard players set #65 ender_tri 65
scoreboard players set #100 ender_tri 100
scoreboard players set #m1 ender_tri -1
# configuracion: #active = ticks activos tras el aviso (400 = 20 s) | #base_y = y del suelo del End (el techo queda a +40 = y=100) | #speed = velocidad de las cremas en el eje X (centibloques/tick); Z va al 80 % e Y al 65 %
execute unless score #cfgver ender_tri matches 2 run function ender_attacks:trilinear/reset_cfg
