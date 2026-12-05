# Ultimate v207: un punto de la linea (naranja, cada 4 ticks); desde t20 marca $cx si hay un jugador a 1.6; sigue con fdk/ln_next 1 bloque adelante / ejecutor: global (recursivo) / forzar: /function dke:force/furious_disk
execute if score $m4 dke.fdk matches 0 run particle minecraft:dust{color:[1.0,0.4,0.05],scale:1.3} ~ ~0.15 ~ 0.1 0 0.1 0 1 force @a[distance=..128]
execute if score $t dke.fdk matches 20.. positioned ~ ~1 ~ if entity @a[gamemode=!spectator,distance=..1.6,limit=1] run scoreboard players set $cx dke.fdk 1
scoreboard players remove $ls dke.fdk 1
execute if score $ls dke.fdk matches 1.. positioned ^ ^ ^1 run function dke:fdk/ln_next
