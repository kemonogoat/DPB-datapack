# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v216: estado 6 = salto tras el choque furioso (edh/f_air) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/furious_eye_dash
# Ultimate v211: EYE DASH: tick de una rueda: estado 1 formacion / 2 carga y marca / 4 carrera / 5 caida; giro ($v fotogramas por tick) y cuadrados / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
scoreboard players add @s dke.edht 1
scoreboard players set $v dke.edh 8
execute if score @s dke.edh matches 1 run function dke:edh/w_form
execute if score @s dke.edh matches 2 run function dke:edh/w_chg
execute if score @s dke.edh matches 4 run function dke:edh/w_dash
execute if score @s dke.edh matches 5 run function dke:edh/w_fall
execute if score @s dke.edh matches 6 run function dke:edh/f_air
execute if entity @s[tag=dke.edh.x] run return run function dke:edh/w_kill
scoreboard players operation @s dke.edhk += $v dke.edh
scoreboard players operation @s dke.edhk %= #64 dke.edh
execute at @s rotated as @s run function dke:edh/d_upd
