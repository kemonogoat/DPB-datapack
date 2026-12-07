# ejecutor: beacon. Avanza hacia el centro describiendo una espiral horaria (rumbo = hacia el centro girado 35 grados); al llegar se funde en el pilar
scoreboard players add @s dke.hzang 1
execute store result storage dke:sp v double 0.001 run scoreboard players get @s dke.spv
function dke:compat/sp_go with storage dke:sp
execute positioned 0 ~ 0 if entity @s[distance=..3] run return run function dke:compat/sp_arrive
# DPB mod 1.0: el pilar deja una estela corta de fuego morado en el suelo (se apaga sola en 0,8 s) / ejecutor: pilar dke.sp.bm / forzar: automatico (invocacion de Prime)
execute if predicate dke:chance40 positioned over motion_blocking run dpbhook fire ~ ~ ~ 16
execute if score @s dke.hzang matches 500.. run kill @s
