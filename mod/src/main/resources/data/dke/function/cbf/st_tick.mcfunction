# Ultimate v220: vara clavada: brillo cada 20 ticks; un jugador a 2,5 la hace explotar (creeper); a los 300 ticks (15 s) se apaga / ejecutor: item_display dke.cbf.st / forzar: /function dke:force/chimera_fire
scoreboard players add @s dke.cbf 1
scoreboard players operation $k dke.cbf = @s dke.cbf
scoreboard players operation $k dke.cbf %= $c20 dke.cbf
execute if score $k dke.cbf matches 0 run function dke:cbf/vfx {c:"flash ~ ~ ~ ff7a1a 4 14"}
execute positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..2.5] run return run function dke:cbf/st_boom
execute if score @s dke.cbf matches 300.. run function dke:cbf/vfx {c:"smoke ~ ~ ~ 3a2a22 2 10 30"}
execute if score @s dke.cbf matches 300.. run kill @s
