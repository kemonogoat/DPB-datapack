function dke:f1/t15_init
execute as @a[tag=dke.f1ts,limit=1] store result score $ox dke.f1 run data get entity @s Pos[0] 1000
execute as @a[tag=dke.f1ts,limit=1] store result score $oz dke.f1 run data get entity @s Pos[2] 1000
