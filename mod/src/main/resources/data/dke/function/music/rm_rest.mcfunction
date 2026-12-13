# Ultimate v160: descanso tras la oleada $rw: solo tras la 5 cambia la musica (break before final waves en bucle, pista 3); tras la 1-3 sigue el tema 1-3 / ejecutor: servidor (raid/cleared) / forzar: scoreboard players set $rw dke.raid 5 y function dke:music/rm_rest
execute if score $rw dke.raid matches 5 run function dke:music/rm_go {t:3,i:0}
