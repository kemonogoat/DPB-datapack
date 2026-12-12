# Ultimate v220: punto al azar de la isla (15-55 del centro, hasta 15 intentos; sin vacio ni pilares/pincho/portal/agua #dke:fdr_bad) / ejecutor: global / forzar: /function dke:force/chimera_fire
scoreboard players add $pn dke.cbf 1
execute store result storage dke:cbf rt.a int 1 run random value 0..359
execute store result storage dke:cbf rt.r int 1 run random value 15..55
function dke:cbf/pt_try with storage dke:cbf rt
function dke:cbf/pt_ok
execute unless entity @e[type=minecraft:marker,tag=dke.cbf.pt,limit=1] if score $pn dke.cbf matches ..14 run function dke:cbf/pt_pick
