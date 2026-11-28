# Ultimate v89: arranque retrasado de la musica de Prime tras saltar el dialogo ($m2d, lo pone compat/seq_end). Ejecutor: global, cada tick. Forzar: golpear al mob central durante el dialogo
execute if score $m2d dke.compat matches 1 run function dke:compat/music2_begin
execute if score $m2d dke.compat matches 1.. run scoreboard players remove $m2d dke.compat 1
# v69: musica de la pelea. Estados $mst: 0 nada/ambiente, 1 intro HATE, 2 bucle HATE, 3 secuencia del huevo (intermission + intro final), 4 bucle de la fase final.
# Cada jugador lleva su propio tick de inicio de pista (dke.mh / dke.mf / dke.ma) para relanzar el bucle justo al acabar y para alinear los fade-out.
execute store result score $now dke.compat run time query gametime
# v116: jugadores que vuelven al mundo: relanzar su musica
execute as @a[scores={dke.left=1..}] run function dke:music/rejoin
execute store success score $mf dke.compat if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1}]
execute store success score $md dke.compat if entity @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon]
# aprende cuantos ticks tarda la animacion hasta que aparece el dragon ($dlen) para lanzar la intro a tiempo la proxima vez
execute if score $md dke.compat matches 1 if score $seen dke.compat matches 0 if score $im dke.compat matches 1.. if score $it dke.compat matches 300..1000 run scoreboard players operation $dlen dke.compat = $it dke.compat
execute if score $md dke.compat matches 1 run scoreboard players set $seen dke.compat 1
execute if score $md dke.compat matches 1 run scoreboard players set $mdz dke.compat 0
execute if score $md dke.compat matches 0 run scoreboard players add $mdz dke.compat 1
execute if score $mf dke.compat matches 1 run scoreboard players set $mfz dke.compat 0
execute if score $mf dke.compat matches 0 run scoreboard players add $mfz dke.compat 1
# 1) animacion de aparicion (opcional, $intro_at): cristales del portal con rayo y aun sin dragon
execute if score $md dke.compat matches 0 if score $im dke.compat matches 0 if score $mdone dke.compat matches 0 in minecraft:the_end positioned 0 63 0 if entity @e[type=minecraft:end_crystal,distance=..8,nbt={BeamTarget:{}},limit=1] run function dke:compat/music_anim_begin
execute if score $im dke.compat matches 1.. if score $seen dke.compat matches 0 run scoreboard players add $it dke.compat 1
# v85: sin intro HATE (se quita music_intro_play)
execute if score $im dke.compat matches 1.. if score $seen dke.compat matches 0 if score $it dke.compat matches 1500.. run function dke:compat/music_reset
# 2) aparece el dragon de la fase 1: intro HATE (si no sonó ya) y, al acabar, el drop en bucle
# 2b) intermission (empieza unos segundos despues de morir la fase 1, ver music/seq_begin)
execute if score $mst dke.compat matches 3 if score $ist dke.compat matches 1.. if score $now dke.compat >= $ist dke.compat run function dke:music/inter_play
# 3) fase final
execute if score $mst dke.compat matches 4 run function dke:music/final_run
# 4) fade-outs en curso y ambiente
execute if score $ff dke.compat matches 1 run function dke:music/final_fade_tick
function dke:music/ambient_tick
# 5) fin de la pelea (ningun dragon durante 10 s tras haberlo visto): se reinicia
execute if score $seen dke.compat matches 1 if score $mdz dke.compat matches 200.. run function dke:compat/music_reset
