# DPB mod 1.0.69: parte de TOWER SONIC (torres)
execute facing entity @e[type=minecraft:marker,tag=dke.f1mark,limit=1] feet run function dke:f1/sonic_start
kill @e[type=minecraft:marker,tag=dke.f1mark]
tag @a remove dke.f1ts
