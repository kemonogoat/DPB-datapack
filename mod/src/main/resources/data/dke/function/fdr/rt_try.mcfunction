# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# Ultimate v203: macro de fdr/rt_pick: pone el marcador dke.fdr.rt en el suelo a $(r) bloques del centro con angulo $(a) / ejecutor: global / forzar: /function dke:force/furious_drill
$execute positioned 0 0 0 rotated $(a) 0 positioned ^ ^ ^$(r) positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.fdr.rt"]}
