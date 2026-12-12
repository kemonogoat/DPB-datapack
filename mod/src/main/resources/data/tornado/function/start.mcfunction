# tornado:start
# Invoca un tornado en la posicion de quien ejecuta (usar desde el dragon: execute at <punto> run function tornado:start)
summon minecraft:marker ~ ~ ~ {Tags:["tornado_core","tornado_newcore"]}
tag @n[type=minecraft:marker,tag=tornado_newcore] remove tornado_newcore
