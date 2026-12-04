# Ultimate v119: zona de peligro bajo el ghast mientras se carga el rayo: dos anillos (radio 8 y 4) cada 4 ticks. Ejecutor: suelo bajo el ghast. Forzar: /function dke:force/ghastmine
scoreboard players operation $gq dke.gm = @s dke.gm
scoreboard players set $4 dke.gm 4
scoreboard players operation $gq dke.gm %= $4 dke.gm
execute if score $gq dke.gm matches 0 run function dke:vfx/gr_8 {c:"[1.0,0.075,0.973]",s:1.4}
execute if score $gq dke.gm matches 2 run function dke:vfx/gr_4 {c:"[1.0,0.6,0.98]",s:1.2}
