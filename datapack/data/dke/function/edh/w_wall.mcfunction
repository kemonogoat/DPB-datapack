# DPB mod 1.0.16: choque de la rueda (tambien la furiosa) con un bloque solido a la altura de su centro: se parte en 2 ruedas del nivel siguiente; la pequena solo se rompe / ejecutor: rueda dke.edh.w (en su centro y con su rotacion) / forzar: /function dke:force/eye_dash
execute if score @s dke.edhl matches 1 unless block ^ ^ ^2.6 #dke:osl_soft run return run function dke:edh/split
execute if score @s dke.edhl matches 2 unless block ^ ^ ^1.9 #dke:osl_soft run return run function dke:edh/split
execute if score @s dke.edhl matches 3 unless block ^ ^ ^0.6 #dke:osl_soft run return run function dke:edh/split
