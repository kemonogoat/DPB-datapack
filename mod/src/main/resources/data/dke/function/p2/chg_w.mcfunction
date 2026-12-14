# DPB mod 1.0.69: parte de ABYSSAL CHARGES (Prime)
# Ultimate v118: marca de impacto: anillo del radio del fuego que se dibuja cada 3 ticks y una cruz en el centro; dura hasta que cae la carga (max 10 s). Ejecutor: marcador dke.chg.w. Forzar: /function dke:p2/chg_go (como dragon: /execute as @e[type=ender_dragon,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/chg_go)
scoreboard players add @s dke.cgt 1
execute if score @s dke.cgt matches 200.. run return run kill @s
scoreboard players operation $cm dke.sq = @s dke.cgt
scoreboard players set $3 dke.sq 3
scoreboard players operation $cm dke.sq %= $3 dke.sq
execute if score $cm dke.sq matches 0 store result storage dke:chg fx.r int 1 run scoreboard players get @s dke.cgr
execute if score $cm dke.sq matches 0 run function dke:p2/chg_w_m with storage dke:chg fx
execute positioned over motion_blocking run particle minecraft:dragon_breath ~ ~0.2 ~ 0.3 0 0.3 0.01 1 force @a[distance=..128]
