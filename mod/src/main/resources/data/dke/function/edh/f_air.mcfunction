# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.16: fuego morado del mod en vez de llamas vanilla / ejecutor: rueda dke.edh.f / forzar: /function dke:force/furious_eye_dash
# Ultimate v216: FURIOUS EYE DASH: estado 6: la rueda sube 10 bloques (velocidad 1.27, gravedad 0.08 por tick en centesimas: dke.fmx altura, dke.fmvy velocidad, dke.fmy base, dke.fmz rebotes), cae, rebota (55 %) y al posarse vuelve a cargar (estado 2) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/furious_eye_dash
scoreboard players operation @s dke.fmx += @s dke.fmvy
scoreboard players remove @s dke.fmvy 8
execute if score @s dke.fmx matches ..0 run function dke:edh/f_bounce
scoreboard players operation $y dke.edh = @s dke.fmy
scoreboard players operation $y dke.edh += @s dke.fmx
execute store result entity @s Pos[1] double 0.01 run scoreboard players get $y dke.edh
