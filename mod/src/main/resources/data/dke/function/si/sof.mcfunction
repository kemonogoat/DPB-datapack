# Ultimate v184: la pelea viene de la invocacion nueva: Set of Fools empieza sin el ojo del inicio (la raid arranca sola con $p1w 0); v181: la raid empieza ya (oleada 1 en el siguiente tick de la raid) sin titulos; v182: sin welcome (antes sonaba 1 tick y se cortaba junto al tema 1-3): v184: el dragon aparece durante el fade out de la parte 2 y la oleada 1 + tema 1-3 (raid/next -> music/rm_set) empiezan 24 ticks despues, al acabar la parte 2, separados del tick del dragon; el ojo de los descansos sigue / ejecutor: dragon (p1s/begin) / forzar: automatico
scoreboard players set $p1w dke.compat 0
scoreboard players set $pmn dke.compat 0
stopsound @a * dke:music.p1_pre
scoreboard players reset @a dke.pmh
function dke:raid/start
scoreboard players set $rt dke.raid 24
scoreboard players set $go dke.si 0
