# DPB mod 1.0.8: el ultimo minuto antes de Prime (qt 776..1975, con la invocacion) la isla se agrieta poco a poco cada vez mas
# (grietas de lava de la raid: /dpbhook island damage 1..7, un nivel cada 170 ticks) y suena el terremoto en bucle (11 s) junto
# con todo lo demas. Si se salta el monologo los niveles que faltan llegan de uno en uno (cada 40 ticks). Ejecutor: global.
# Forzar: /dpb skip monologue
scoreboard players set #170 dke.compat 170
scoreboard players set #220 dke.compat 220
scoreboard players set #40 dke.compat 40
scoreboard players operation #ql dke.compat = $qt dke.compat
scoreboard players remove #ql dke.compat 776
scoreboard players operation #qm dke.compat = #ql dke.compat
scoreboard players operation #qm dke.compat %= #220 dke.compat
execute if score #qm dke.compat matches 0 as @a[predicate=dke:dragon_lair] at @s run playsound dke:fx.earthquake hostile @s ~ ~ ~ 1 1
scoreboard players operation #ql dke.compat /= #170 dke.compat
scoreboard players add #ql dke.compat 1
execute if score #ql dke.compat matches 8.. run scoreboard players set #ql dke.compat 7
execute unless score $crk dke.compat matches 0.. run scoreboard players set $crk dke.compat 0
execute if score #ql dke.compat <= $crk dke.compat run return 0
scoreboard players operation #qm dke.compat = $qt dke.compat
scoreboard players operation #qm dke.compat %= #40 dke.compat
execute if score $crk dke.compat matches 1.. unless score #qm dke.compat matches 0 run return 0
scoreboard players add $crk dke.compat 1
execute store result storage dke:sp crk int 1 run scoreboard players get $crk dke.compat
function dke:compat/seq_crack with storage dke:sp
