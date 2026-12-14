# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.42: al tercer choque la rueda se parte en 2 ruedas menores (edh/split) / ejecutor: rueda dke.edh.w / forzar: /dpbhook chest eye y dejarse golpear
# DPB mod 1.0.34: choque de la rueda NORMAL con un jugador: estalla (VFX lines blast + zap), se para y vuelve a cargar contra el
# jugador (estado 2, w_chg0); al tercer choque se rompe / ejecutor: rueda dke.edh.w (en su posicion) / forzar: /dpbhook chest eye y dejarse golpear
execute if score @s dke.edhl matches 1 run dpbvfx lines blast ~ ~-2 ~ 0.45 0 2EFF9B 18
execute unless score @s dke.edhl matches 1 run dpbvfx lines blast ~ ~-1 ~ 0.3 0 2EFF9B 16
dpbvfx lines zap ~ ~-1.5 ~ 1.4 0 2EFF9B 12
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 2 1.2
playsound minecraft:block.amethyst_block.break hostile @a[distance=..64] ~ ~ ~ 3 0.6
execute if entity @s[tag=dke.edh.n2] run function dke:edh/split_fx
execute if entity @s[tag=dke.edh.n2] run function dke:edh/split
execute if entity @s[tag=dke.edh.n2] run return run tag @s add dke.edh.x
execute if entity @s[tag=dke.edh.n1] run tag @s add dke.edh.n2
tag @s add dke.edh.n1
scoreboard players set @s dke.edh 2
scoreboard players set @s dke.edht 0
function dke:edh/w_chg0
