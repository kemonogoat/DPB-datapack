# Ultimate v199: al acabar un ataque: si ya salieron TODOS los ataques activos de la lista, lista nueva (p2/sq_done, con FURIOUS HYPERCHARGE cada 2 listas). Sustituye al limite $lim que acortaba la lista con los cristales / ejecutor: global / forzar: automatico (p2/sched)
scoreboard players set $sqx dke.sq 0
function dke:p2/sq_cnt
execute if score $sqa dke.sq matches 0 run function dke:p2/sq_done
