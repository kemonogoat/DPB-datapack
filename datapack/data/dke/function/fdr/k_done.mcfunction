# Ultimate v200: cuenta las grietas acabadas: a las 3 salta (fdr/jump, maximo 2 saltos); tras el 2o salto, a las 3 grietas termina (sd/stop -> volcan); si no, nueva grieta / ejecutor: global / forzar: /function dke:force/furious_drill
scoreboard players add $kc dke.sd 1
# Ultimate v201: a las 3 grietas espera 4 s ($jw dke.sd 80, fdr/jw_tick) antes del salto / ejecutor: global / forzar: /function dke:force/furious_drill
execute if score $kc dke.sd matches 3.. if score $jn dke.sd matches ..1 run return run scoreboard players set $jw dke.sd 80
execute if score $kc dke.sd matches 3.. run return run function dke:sd/stop
function dke:sd/k_reset
