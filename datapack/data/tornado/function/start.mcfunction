# tornado:start
# Invoca un tornado en la posicion de quien ejecuta (usar desde el dragon: execute at <punto> run function tornado:start)
# El nucleo guarda en tornado_id un desfase aleatorio (0-119) para que la succion visual de cada tornado sea distinta.
summon minecraft:marker ~ ~ ~ {Tags:["tornado_core","tornado_newcore"]}
execute store result score @n[type=minecraft:marker,tag=tornado_newcore] tornado_id run random value 0..119
tag @n[type=minecraft:marker,tag=tornado_newcore] remove tornado_newcore
