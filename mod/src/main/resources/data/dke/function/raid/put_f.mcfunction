# macro: id, v. RESPALDO 1: una de las 10 torres de la isla por coordenadas fijas
$data modify storage dke:raid j set value {id:"$(id)",v:"$(v)"}
execute store result storage dke:raid j.lx int 1 run random value -4..4
execute store result storage dke:raid j.dd int 1 run random value 12..15
execute store result score $tw dke.raid run random value 0..9
execute if score $tw dke.raid matches 0 run data modify storage dke:raid j merge value {tx:42,tz:0}
execute if score $tw dke.raid matches 1 run data modify storage dke:raid j merge value {tx:34,tz:25}
execute if score $tw dke.raid matches 2 run data modify storage dke:raid j merge value {tx:13,tz:40}
execute if score $tw dke.raid matches 3 run data modify storage dke:raid j merge value {tx:-13,tz:40}
execute if score $tw dke.raid matches 4 run data modify storage dke:raid j merge value {tx:-34,tz:25}
execute if score $tw dke.raid matches 5 run data modify storage dke:raid j merge value {tx:-42,tz:0}
execute if score $tw dke.raid matches 6 run data modify storage dke:raid j merge value {tx:-34,tz:-25}
execute if score $tw dke.raid matches 7 run data modify storage dke:raid j merge value {tx:-13,tz:-40}
execute if score $tw dke.raid matches 8 run data modify storage dke:raid j merge value {tx:13,tz:-40}
execute if score $tw dke.raid matches 9 run data modify storage dke:raid j merge value {tx:34,tz:-25}
function dke:raid/put_ft with storage dke:raid j
