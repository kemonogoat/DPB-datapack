# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/init  (idempotente; lo llaman start y test)
scoreboard objectives add ender_grid dummy
# constantes
scoreboard players set #2 ender_grid 2
scoreboard players set #4 ender_grid 4
scoreboard players set #100 ender_grid 100
scoreboard players set #500 ender_grid 500
scoreboard players set #7071 ender_grid 7071
scoreboard players set #10000 ender_grid 10000
# configuracion (solo si no existe)
# #waves: oleadas por ataque (0 = infinito hasta stop) | #hold: ticks quieta arriba | #fall: ticks de caida | #top_y / #floor_y: alturas (bloques)
execute unless score #cfgver ender_grid matches 2 run function dke:grid/reset_cfg
execute unless score #variant ender_grid matches -2147483648.. run scoreboard players set #variant ender_grid 1
execute unless score #o1 ender_grid matches -2147483648.. run scoreboard players set #o1 ender_grid 0
execute unless score #o2 ender_grid matches -2147483648.. run scoreboard players set #o2 ender_grid 0
