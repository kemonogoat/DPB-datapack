# Ultimate v140: aviso de la tecla suelta: la espada brilla y suelta destellos. Ejecutor: espada dke.qs.l. Forzar: /function dke:qte/sword_a_ok
data merge entity @s {Glowing:1b,glow_color_override:16777215,brightness:{sky:15,block:15}}
particle minecraft:flash ~ ~0.6 ~ 0 0 0 0 1 force
particle minecraft:end_rod ~ ~0.6 ~ 0.2 0.6 0.2 0.08 20 force
