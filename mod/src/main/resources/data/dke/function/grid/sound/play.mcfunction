# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/sound/play   (as player, at player, cada tick). Avisos y caida. Tiempos en #t (espera) y #k (caida)
execute if score #t ender_grid matches 0 run playsound minecraft:entity.warden.sonic_charge master @s ~ ~ ~ 1.0 1.3
execute if score #t ender_grid matches 0 run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.0 0.7
execute if score #t ender_grid matches 7 run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 1.0 1.0
execute if score #t ender_grid matches 14 run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 1.0 1.5
execute if score #k ender_grid matches 1 run playsound minecraft:entity.wind_charge.wind_burst master @s ~ ~ ~ 0.8 0.7
execute if score #k ender_grid matches 1 run playsound minecraft:block.respawn_anchor.set_spawn master @s ~ ~ ~ 0.7 1.4
execute if score #k ender_grid matches 3 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.8 0.6
execute if score #k ender_grid matches 6 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.8 0.7
execute if score #k ender_grid matches 9 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.8 0.8
execute if score #k ender_grid matches 12 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.8 0.9
execute if score #k ender_grid matches 15 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.8 1.0
execute if score #k ender_grid matches 18 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.8 1.1
execute if score #k ender_grid matches 21 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.8 1.2
execute if score #k ender_grid matches 24 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.8 1.3
execute if score #k ender_grid matches 27 run playsound minecraft:block.sculk.charge master @s ~ ~ ~ 0.8 1.4
execute if score #k ender_grid matches 10 run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1.2 0.9
execute if score #k ender_grid matches 20 run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1.2 0.9
