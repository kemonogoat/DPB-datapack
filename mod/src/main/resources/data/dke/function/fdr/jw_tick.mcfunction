# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# Ultimate v201: espera de 4 s tras 3 grietas de FURIOUS DRILL: baja $jw dke.sd y al llegar a 0 salta (fdr/jump) / ejecutor: global (sd/drill) / forzar: /function dke:force/furious_drill
scoreboard players remove $jw dke.sd 1
execute if score $jw dke.sd matches ..0 run function dke:fdr/jump
