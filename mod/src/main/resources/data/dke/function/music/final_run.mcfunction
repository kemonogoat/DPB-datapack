execute as @a[predicate=dke:music_zone] run function dke:music/final_player
execute as @a[predicate=!dke:music_zone,scores={dke.mf=0..}] run function dke:music/final_leave
execute store success score $m34 dke.compat if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,dke.seq=0}]
execute if score $m34 dke.compat matches 1 run scoreboard players set $mz dke.compat 0
execute if score $m34 dke.compat matches 0 run scoreboard players add $mz dke.compat 1
# v80: durante el ciclo de Chimera Blaze (intro/tema/Prime) el fade de fin de fase NO se activa (cortaba la musica de Prime y arrancaba el ambiente)
execute if score $st dke.cb matches 2..3 if score $cmm dke.cb matches 1..3 run scoreboard players set $mz dke.compat 0
execute if score $mz dke.compat matches 20.. run function dke:music/final_fade_begin
# DPB mod 1.0.69: dragon muriendo sin leer NBT (compat/is_phase9) / ejecutor: global / forzar: matar al dragon
scoreboard players set #p9 dke.compat 0
execute as @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon] if function dke:compat/is_phase9 run scoreboard players set #p9 dke.compat 1
execute if score #p9 dke.compat matches 1 run function dke:music/final_fade_begin
