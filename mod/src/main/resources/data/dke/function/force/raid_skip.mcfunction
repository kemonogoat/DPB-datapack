# DPB mod 1.0.53: SALTA la raid (force/raid_clear) y pone el tema final de la raid; el ojo del centro sale ya ($rfx 2, sin esperar el final del cofre); con el ojo ya fuera ($p1s 2) hace como si lo golpearas (p1s/eye_go) / ejecutor: jugador o servidor / forzar: /dpb skip raid
execute if score $p1s dke.compat matches 2 run return run function dke:p1s/eye_go
execute if function dke:force/raid_clear run function dke:music/rm_set
execute if score $p1s dke.compat matches 1 run scoreboard players set $rfx dke.raid 2
execute if score $p1s dke.compat matches 1 run scoreboard players set $rft dke.raid 200
