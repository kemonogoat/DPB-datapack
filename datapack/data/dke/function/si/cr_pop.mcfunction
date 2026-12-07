# DPB mod 1.0.2g: un cristal de la reinvocacion desaparece con destello y el sonido del ojo de ender / ejecutor: cristal del End / forzar: function dke:si/cr_go
particle minecraft:end_rod ~ ~1 ~ 0.3 0.6 0.3 0.12 30 force
particle minecraft:portal ~ ~1 ~ 0.3 0.5 0.3 0.9 40 force
playsound minecraft:entity.ender_eye.death neutral @a ~ ~ ~ 2 0.8
playsound minecraft:block.respawn_anchor.charge neutral @a ~ ~ ~ 1.5 1.2
kill @s
