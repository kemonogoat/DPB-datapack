# Los 4 cristales rotos: se cancela el ataque de torre en curso y empieza la secuencia
scoreboard players set $p1s dke.compat 2
function dke:raid/stop
scoreboard players set $p1q dke.compat 0
scoreboard players set $tcv dke.f1 20
scoreboard players set $p1h dke.compat 0
# Ultimate v155: al romper los cristales: suena el outro (rm_set9, luego silencio hasta la Chaos Prison) y cada torre lanza una perla de ender al centro (pl_launch) / ejecutor: servidor / forzar: function dke:p1s/to_s2
function dke:music/rm_set9
execute as @e[type=minecraft:marker,tag=dke.rpl] at @s run function dke:p1s/pl_launch
kill @e[type=minecraft:marker,tag=dke.rpl]
function dke:f1/tower_end
