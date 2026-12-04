# dke:grid/stop   Cancela el ataque
scoreboard players set #run ender_grid 0
schedule clear dke:grid/loop
tag @a remove eg_hit
tag @a remove eg_drew
