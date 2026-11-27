# tornado:seat/rise   (as seat tornado_launching, at @s)
# Vuelo: ^arriba 2.5 por tick x #launch_up (40) ticks = ~100 bloques; ^adelante 0.8 por tick en la direccion aleatoria elegida (~32 bloques).
# Cambia 2.5 / 0.8 para ajustar altura / desplazamiento lateral.
scoreboard players add @s tornado_t 1
scoreboard players set #has tornado_t 0
execute on passengers run scoreboard players set #has tornado_t 1
execute if score #has tornado_t matches 0 run return run kill @s
tp @s ^ ^2.5 ^0.8
execute on passengers run scoreboard players set @s tornado_imm 80
particle minecraft:cloud ~ ~0.3 ~ 0.3 0.3 0.3 0.05 1 force
particle minecraft:large_smoke ~ ~0.3 ~ 0.2 0.2 0.2 0.02 1 force
execute unless score #launch_up tornado_cfg matches -2147483648.. run scoreboard players set #launch_up tornado_cfg 40
execute if score @s tornado_t >= #launch_up tornado_cfg run function tornado:seat/peak
execute if score @s tornado_t matches 100.. run function tornado:seat/peak
