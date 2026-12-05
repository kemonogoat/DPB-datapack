# Ultimate v202: un paso de la linea: particula (cada 4 ticks), deteccion de jugador a <=1.6 (desde t20) y sigue hasta dke.osl.e2 / ejecutor: punto de la linea / forzar: /function dke:force/obsidian_slash
execute if score $m dke.osl matches 0 run particle minecraft:dust{color:[0.8,0.1,0.25],scale:1.3} ~ ~-0.6 ~ 0.1 0 0.1 0 1 force @a[distance=..128]
execute if score $t dke.osl matches 20.. if entity @a[gamemode=!spectator,distance=..1.6,limit=1] run scoreboard players set $cx dke.osl 1
scoreboard players remove $ls dke.osl 1
execute if entity @e[type=minecraft:marker,tag=dke.osl.e2,distance=..1,limit=1] run return 0
execute if score $ls dke.osl matches 1.. positioned ^ ^ ^1 run function dke:osl/ln_step
