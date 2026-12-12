# Ultimate v217: ademas Chimera frena y flota (mod DPB AI hover). Antes: ejecutor: dragon al 25 %. Pausa amigable: no se inician ataques nuevos (p2/sched), el dragon y Chimera se quedan quietos, lo que ya volaba sigue; Furious Dive se cancela y se repetira
scoreboard players set $pause dke.cb 1
scoreboard players set $pt dke.cb 0
execute if score $dh dke.cb < $d25 dke.cb store result entity @s Health float 0.1 run scoreboard players get $d25 dke.cb
data modify entity @s NoAI set value 1b
kill @e[type=minecraft:marker,tag=dke.fdarm]
kill @e[type=minecraft:item_display,tag=dke.fdb]
function dke:p2/fd_end
scoreboard players set $ufd dke.sq 0
# Ultimate v220: la pausa corta el ataque FIRE
execute if score $ph dke.cbf matches 1.. run function dke:cbf/clear
function dke:cb/ai {c:"hover"}
