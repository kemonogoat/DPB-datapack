# Ultimate v160: musica al empezar la oleada $rw. Pistas ($rmw): 1 tema 1-3, 2 tema 4-5, 3 break before final waves, 4 tema finals 6-7. Oleadas 4 y 6: intro 4-6 y luego su tema; las demas siguen la pista si ya suena / ejecutor: servidor (raid/next) / forzar: scoreboard players set $rw dke.raid N y function dke:music/rm_set
execute if score $rw dke.raid matches 4 run return run function dke:music/rm_go {t:2,i:1}
execute if score $rw dke.raid matches 6 run return run function dke:music/rm_go {t:4,i:1}
execute if score $rw dke.raid matches 1..3 run return run function dke:music/rm_keep {t:1}
execute if score $rw dke.raid matches 5 run return run function dke:music/rm_keep {t:2}
execute if score $rw dke.raid matches 7.. run return run function dke:music/rm_keep {t:4}
