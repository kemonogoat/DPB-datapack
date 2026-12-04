# Los 4 cristales rotos: se cancela el ataque de torre en curso y empieza la secuencia
scoreboard players set $p1s dke.compat 2
function dke:raid/stop
scoreboard players set $p1q dke.compat 0
scoreboard players set $tcv dke.f1 20
scoreboard players set $p1h dke.compat 0
# Ultimate v160: al destruir las torres suena el outro nuevo (rm_set9, luego silencio) y aparece el ojo de ender en el centro, esperando un golpe o un disparo (etapa 2, p1s/s2); sin perlas / ejecutor: servidor / forzar: function dke:p1s/to_s2
function dke:music/rm_set9
function dke:f1/tower_end
function dke:p1s/eye_spawn
