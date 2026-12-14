# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.16: 2 bloques por tick como en la carrera, y tambien se parte si choca con un muro cayendo / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v216: si hubo choque furioso en la caida no vuelve a rodar / ejecutor: rueda dke.edh.w / forzar: /function dke:force/furious_eye_dash
# Ultimate v211: EYE DASH: caida al vacio: sigue avanzando 1 bloque/tick y cae con gravedad (0.08/tick, maximo 2); si vuelve a haber suelo sigue rodando; por debajo de y -10 desaparece / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# DPB mod 1.0.20: cae avanzando 4 bloques por tick (el doble) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
execute at @s rotated as @s run tp @s ^ ^ ^4
scoreboard players add @s dke.fmvy 8
execute if score @s dke.fmvy matches 201.. run scoreboard players set @s dke.fmvy 200
execute store result score $y dke.edh run dpbhook dget y 100
scoreboard players operation $y dke.edh -= @s dke.fmvy
execute store result entity @s Pos[1] double 0.01 run scoreboard players get $y dke.edh
execute at @s run function dke:edh/w_hit
execute if entity @s[tag=dke.edh.x] run return 0
execute at @s rotated as @s run function dke:edh/w_wall
execute if entity @s[tag=dke.edh.x] run return 0
execute unless score @s dke.edh matches 5 run return 0
execute at @s run function dke:edh/vd
execute if score $vd dke.edh matches 0 run scoreboard players set @s dke.fmvy 0
execute if score $vd dke.edh matches 0 run scoreboard players set @s dke.edh 4
execute if entity @s[y=-200,dy=190] run tag @s add dke.edh.x
