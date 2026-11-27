# tornado:player/check   (as player con tag tornado_caught, cada tick)
# Si el jugador esta marcado pero su asiento ya no existe, se limpia el estado.
execute unless score @s tornado_id matches -2147483648.. run return run function tornado:player/free
scoreboard players operation #pid tornado_id = @s tornado_id
scoreboard players set #found tornado_t 0
execute as @e[type=minecraft:armor_stand,tag=tornado_seat] if score @s tornado_id = #pid tornado_id run scoreboard players set #found tornado_t 1
execute if score #found tornado_t matches 0 run function tornado:player/free
