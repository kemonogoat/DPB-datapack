# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v135: trozo de obsidiana en el suelo: dura 4 s y se encoge. Ejecutor: block_display dke.sd.ch (compat/phase_tick). Forzar: /function dke:force/soul_drill
scoreboard players add @s dke.sdi 1
execute if score @s dke.sdi matches 70 run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{scale:[0.01f,0.01f,0.01f]}}
execute if score @s dke.sdi matches 80.. run kill @s
