# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# Ultimate v203: busca un punto al azar de la isla para el salto (angulo 0-359, 15-55 bloques del centro 0,0; hasta 10 intentos): descarta el vacio y pilares/pincho/portal/agua (#dke:fdr_bad) / ejecutor: global / forzar: /function dke:force/furious_drill
scoreboard players add $rtn dke.sd 1
execute store result storage dke:sd rt.a int 1 run random value 0..359
execute store result storage dke:sd rt.r int 1 run random value 15..55
function dke:fdr/rt_try with storage dke:sd rt
execute as @e[type=minecraft:marker,tag=dke.fdr.rt] at @s if block ~ ~-1 ~ #dke:fdr_bad run kill @s
execute as @e[type=minecraft:marker,tag=dke.fdr.rt] at @s if entity @s[y=-200,dy=210] run kill @s
execute unless entity @e[type=minecraft:marker,tag=dke.fdr.rt,limit=1] if score $rtn dke.sd matches ..9 run function dke:fdr/rt_pick
