# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v200: una grieta termino: en FURIOUS DRILL la cuenta fdr/k_done; si no, sd/k_reset (nueva grieta) / ejecutor: global / forzar: /function dke:force/soul_drill
execute if score $fur dke.sd matches 1 run return run function dke:fdr/k_done
function dke:sd/k_reset
