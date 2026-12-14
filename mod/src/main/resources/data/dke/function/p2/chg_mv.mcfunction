# DPB mod 1.0.69: parte de ABYSSAL CHARGES (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2E9BFF, blanco -> FFA62E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# ejecutor: charge en vuelo. Pequena = rapida (1,1 b/tick), mediana 0,7, grande lenta 0,45
execute if score @s dke.cgr matches 2 run tp @s ^ ^ ^1.1
execute if score @s dke.cgr matches 4 run tp @s ^ ^ ^0.7
execute if score @s dke.cgr matches 6 run tp @s ^ ^ ^0.45
particle minecraft:dust_color_transition{from_color:[0.18,0.608,1.0],to_color:[0.098,0.333,0.549],scale:1.6} ~ ~ ~ 0.15 0.15 0.15 0 3 force @a[distance=..110]
particle minecraft:dragon_breath ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..110]
# Ultimate v118: estela extra: espiral de dust y llamas de alma. Forzar: /function dke:p2/chg_go (como dragon: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_go)
function dke:p2/chg_trail with storage dke:chg fx
scoreboard players add @s dke.cgt 1
execute if score @s dke.cgt matches 240.. run return run kill @s
execute if entity @a[distance=..1.6,gamemode=!spectator,limit=1] run return run function dke:p2/chg_hit
execute unless block ~ ~ ~ minecraft:air run return run function dke:p2/chg_hit
execute unless block ~ ~-0.5 ~ minecraft:air run return run function dke:p2/chg_hit
