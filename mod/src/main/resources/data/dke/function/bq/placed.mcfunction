# v45: un jugador coloca un bloque en el End. Si el shulker de Crystal Raid ya aparecio ($bqon) y el dragon sigue vivo, el bloque se destruira a los 20 s. Ejecutor: jugador
advancement revoke @s only dke:bq_placed
execute unless score $bqon dke.bq matches 1 run return 0
scoreboard players set $k dke.bq 0
execute anchored eyes positioned ^ ^ ^ run function dke:bq/ray
