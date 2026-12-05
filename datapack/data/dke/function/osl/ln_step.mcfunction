# Ultimate v203: un punto de la linea (a ras de suelo): particula cada 4 ticks, desde t20 detecta jugador a <=1.6 y pasa al siguiente bloque (osl/ln_next); maximo 200 / ejecutor: punto de la linea, mirando en horizontal a la torre / forzar: /function dke:force/obsidian_slash
execute if score $m dke.osl matches 0 run particle minecraft:dust{color:[0.8,0.1,0.25],scale:1.3} ~ ~0.15 ~ 0.1 0 0.1 0 1 force @a[distance=..128]
execute if score $t dke.osl matches 20.. positioned ~ ~1 ~ if entity @a[gamemode=!spectator,distance=..1.6,limit=1] run scoreboard players set $cx dke.osl 1
scoreboard players remove $ls dke.osl 1
execute if score $ls dke.osl matches 1.. positioned ^ ^ ^1 run function dke:osl/ln_next
