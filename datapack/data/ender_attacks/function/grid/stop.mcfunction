# ender_attacks:grid/stop   Cancela el ataque
scoreboard players set #run ender_grid 0
schedule clear ender_attacks:grid/loop
tag @a remove eg_hit
tag @a remove eg_drew
