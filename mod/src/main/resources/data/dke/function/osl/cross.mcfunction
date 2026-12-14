# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v202: un jugador cruzo la linea: el disco sale de la torre y va a la marcada (osl/go) / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run playsound minecraft:block.beacon.power_select hostile @a[distance=..128] ~ ~ ~ 3 0.5
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
function dke:osl/go
