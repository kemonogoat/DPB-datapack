# Ultimate v181: la pelea viene de la invocacion nueva: Set of Fools empieza sin el ojo del inicio (la raid arranca sola con $p1w 0); v181: la raid empieza ya (oleada 1 en el siguiente tick de la raid) sin titulos; el ojo de los descansos sigue / ejecutor: dragon (p1s/begin) / forzar: automatico
scoreboard players set $p1w dke.compat 0
function dke:raid/start
scoreboard players set $rt dke.raid 1
scoreboard players set $go dke.si 0
