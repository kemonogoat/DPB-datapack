# tornado:load  (al cargar el datapack o hacer /reload)
scoreboard objectives add tornado_t dummy
scoreboard objectives add tornado_id dummy
scoreboard objectives add tornado_imm dummy
scoreboard objectives add tornado_cfg dummy

# Configuracion por defecto (solo si todavia no existe)
# #launch_ticks: ticks que pasa un jugador en el tornado antes de ser lanzado (120 = 6 s = ~30 bloques de subida)
# #escape: 1 = agacharse suelta al jugador, 0 = se le vuelve a montar
# #slow_fall: 1 = da caida lenta al soltar/lanzar (modo seguro para probar), 0 = la caida mata
execute unless score #launch_ticks tornado_cfg matches -2147483648.. run scoreboard players set #launch_ticks tornado_cfg 120
execute unless score #escape tornado_cfg matches -2147483648.. run scoreboard players set #escape tornado_cfg 0
execute unless score #slow_fall tornado_cfg matches -2147483648.. run scoreboard players set #slow_fall tornado_cfg 1

# Constante usada por suck/tick (periodo del bucle de succion visual)
scoreboard players set #120 tornado_cfg 120

# #launch_up: ticks que dura la levitacion del lanzamiento antes de cortarla en el punto mas alto (40 = 2 s)
# #safe_launch: 1 = tras el punto mas alto da caida lenta (modo seguro para probar). 0 = caes con fuerza (fall damage real)
execute unless score #launch_up tornado_cfg matches -2147483648.. run scoreboard players set #launch_up tornado_cfg 40
execute unless score #safe_launch tornado_cfg matches -2147483648.. run scoreboard players set #safe_launch tornado_cfg 0

# #chase: 1 = el tornado persigue al jugador mas cercano (1,5 bloques/s) durante la fase activa. 0 = quieto
execute unless score #chase tornado_cfg matches -2147483648.. run scoreboard players set #chase tornado_cfg 1
