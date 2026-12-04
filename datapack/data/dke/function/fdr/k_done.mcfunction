# Ultimate v200: cuenta las grietas acabadas: a las 3 salta (fdr/jump, maximo 2 saltos); tras el 2o salto, a las 3 grietas termina (sd/stop -> volcan); si no, nueva grieta / ejecutor: global / forzar: /function dke:force/furious_drill
scoreboard players add $kc dke.sd 1
execute if score $kc dke.sd matches 3.. if score $jn dke.sd matches ..1 run return run function dke:fdr/jump
execute if score $kc dke.sd matches 3.. run return run function dke:sd/stop
function dke:sd/k_reset
