# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# Ultimate v206: simula la parabola de la carga (sube $sv, gravedad 6, tope -120, centesimas) y cuenta los ticks $sn hasta bajar a la altura del objetivo $ty (maximo 120) / ejecutor: item_display dke.fdr.mc / forzar: /function dke:force/furious_drill
scoreboard players add $sn dke.sd 1
scoreboard players operation $sy dke.sd += $sv dke.sd
scoreboard players remove $sv dke.sd 6
execute if score $sv dke.sd matches ..-121 run scoreboard players set $sv dke.sd -120
execute if score $sn dke.sd matches 120.. run return 0
execute if score $sv dke.sd matches ..-1 if score $sy dke.sd <= $ty dke.sd run return 0
function dke:fdr/mc_sim
