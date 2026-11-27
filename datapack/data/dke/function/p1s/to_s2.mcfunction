# Los 4 cristales rotos: se cancela el ataque de torre en curso y empieza la secuencia
scoreboard players set $p1s dke.compat 2
function dke:raid/stop
scoreboard players set $p1q dke.compat 0
scoreboard players set $tcv dke.f1 20
scoreboard players set $p1h dke.compat 0
function dke:music/p1m_stop
function dke:f1/tower_end
