# tornado:core/tick   (as marker tornado_core, at @s)
scoreboard players add @s tornado_t 1
tp @s ~ ~ ~ ~20 ~

# Fase 1 (ticks 1-40): aviso de 2 s. Solo particulas y sonido, no captura
execute if score @s tornado_t matches 1 run playsound minecraft:entity.warden.sonic_charge hostile @a ~ ~ ~ 2.8 0.6
execute if score @s tornado_t matches 1..40 run function tornado:core/warning

# Fase 2 (ticks 41-340): activo 15 s
execute if score @s tornado_t matches 41 run playsound minecraft:entity.lightning_bolt.thunder hostile @a ~ ~ ~ 4.2 0.5
execute if score @s tornado_t matches 41..340 run function tornado:core/active

# Fin
execute if score @s tornado_t matches 341.. run function tornado:core/end

# Persecucion: 0.075 bloques/tick = 1,5 bloques/s hacia el jugador mas cercano (<=120 bloques, no a menos de 1). Se mueve al final del tick.
execute if score @s tornado_t matches 41..340 if score #chase tornado_cfg matches 1 unless entity @p[gamemode=!spectator,distance=..1] facing entity @p[gamemode=!spectator,distance=..120] feet rotated ~ 0 run tp @s ^ ^ ^0.075
execute if score @s tornado_t matches 41..340 if score #chase tornado_cfg matches 1 positioned over motion_blocking_no_leaves run tp @s ~ ~ ~
