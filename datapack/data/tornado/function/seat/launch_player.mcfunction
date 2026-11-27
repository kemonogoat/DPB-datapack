# tornado:seat/launch_player   (as player, at seat)
# El jugador sigue montado durante el vuelo (movimiento fluido). Sin wither mientras vuela.
effect clear @s minecraft:wither
scoreboard players set @s tornado_imm 80
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 1.4 1.4
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 1.4 1.2
playsound minecraft:entity.wind_charge.wind_burst player @a ~ ~ ~ 2.1 0.6
particle minecraft:gust_emitter_large ~ ~ ~ 0 0 0 0 1 force
particle minecraft:electric_spark ~ ~1 ~ 0.5 0.5 0.5 0.5 15 force
particle minecraft:witch ~ ~1 ~ 0.5 0.8 0.5 0.2 4 force
particle minecraft:end_rod ~ ~1 ~ 0.4 0.8 0.4 0.15 3 force
