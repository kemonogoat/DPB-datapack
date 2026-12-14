# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# DPB mod 1.0.16: la linea es una cinta de luz del mod con pulsos (antes polvo de particulas) / ejecutor: igual que antes / forzar: /function dke:force/furious_disk
# Ultimate v207: un punto de la linea (naranja, cada 4 ticks); desde t20 marca $cx si hay un jugador a 1.6; sigue con fdk/ln_next 1 bloque adelante / ejecutor: global (recursivo) / forzar: /function dke:force/furious_disk
scoreboard players operation $e2 dke.fdk = $ls dke.fdk
scoreboard players operation $e2 dke.fdk %= $2 dke.fdk
execute if score $m12 dke.fdk matches 0 if score $e2 dke.fdk matches 0 run dpbvfx fx seg ~ ~0.15 ~ ^ ^0.15 ^2 ff5a1a 1 18
execute if score $t dke.fdk matches 20.. positioned ~ ~1 ~ if entity @a[gamemode=!spectator,distance=..1.6,limit=1] run scoreboard players set $cx dke.fdk 1
scoreboard players remove $ls dke.fdk 1
execute if score $ls dke.fdk matches 1.. positioned ^ ^ ^1 run function dke:fdk/ln_next
