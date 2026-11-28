# Ultimate v155: cola de la oleada: cada 10 ticks saca el primer mob de storage dke:raid q y lo hace aparecer (put_now; el rayo y el sonido van en sk -> sp_fx). $rq = mobs que faltan / ejecutor: servidor (raid/run con oleada activa) / forzar: function dke:raid/q_tick
scoreboard players remove $rsp dke.raid 1
execute if score $rsp dke.raid matches 1.. run return 0
scoreboard players set $rsp dke.raid 10
data modify storage dke:raid j0 set from storage dke:raid q[0]
data remove storage dke:raid q[0]
execute store result score $rq dke.raid run data get storage dke:raid q
function dke:raid/put_now with storage dke:raid j0
# reparto de objetivos al tick siguiente (tambien al recien llegado)
scoreboard players set $tgc dke.raid 1
# la barra crece si un mob trae acompanante (ravager + evoker)
execute store result score #al dke.raid if entity @e[tag=dke.raider]
scoreboard players operation #al dke.raid += $rq dke.raid
scoreboard players operation $rtot dke.raid > #al dke.raid
execute store result bossbar dke:raid max run scoreboard players get $rtot dke.raid
