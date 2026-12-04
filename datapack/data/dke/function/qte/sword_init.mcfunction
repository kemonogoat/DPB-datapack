# Ultimate v139: la espada mira al jugador mas cercano (de canto no) y empieza la caida ($y x100, $v velocidad). Ejecutor: espada dke.qs. Forzar: /function dke:qte/test_sword
tag @s remove dke.qs.n
execute at @s run tp @s ~ ~ ~ facing entity @p[distance=..40] feet
data modify entity @s Rotation[1] set value 0f
execute store result score $y dke.qs run data get entity @s Pos[1] 100
scoreboard players set $v dke.qs 0
