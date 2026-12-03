# Ultimate v183: la pelea viene de la invocacion nueva: Set of Fools empieza sin el ojo del inicio (la raid arranca sola con $p1w 0); v181: la raid empieza ya (oleada 1 en el siguiente tick de la raid) sin titulos; v182: sin welcome (antes sonaba 1 tick y se cortaba junto al tema 1-3): v183: el tema 1-3 empieza aqui mismo (music/rm_go), raid/next lo mantiene; el ojo de los descansos sigue / ejecutor: dragon (p1s/begin) / forzar: automatico
scoreboard players set $p1w dke.compat 0
scoreboard players set $pmn dke.compat 0
stopsound @a * dke:music.p1_pre
scoreboard players reset @a dke.pmh
function dke:raid/start
function dke:music/rm_go {t:1,i:0}
scoreboard players set $rt dke.raid 1
scoreboard players set $go dke.si 0
