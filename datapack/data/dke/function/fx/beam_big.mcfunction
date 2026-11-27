execute store result entity @s Rotation[0] float 1 run random value 0..359
execute store result entity @s Rotation[1] float 1 run random value -90..90
execute store result score $bl dke.fx run random value 9..20
scoreboard players set $k dke.fx 0
execute rotated as @s positioned ^ ^ ^1.5 run function dke:fx/bmw
