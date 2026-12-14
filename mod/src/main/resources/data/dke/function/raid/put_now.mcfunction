# Ultimate v155: aparece YA un mob de la raid (antes raid/put; ahora lo llama la cola raid/q_tick) / ejecutor: servidor / forzar: function dke:raid/put_now {id:"minecraft:zombie",v:"plain"}
# macro: id, v. v304: nivel 0 = mismo metodo que los ataques de invocacion (put_m + spreadplayers). v302: los mobs de cada oleada se REPARTEN por turnos entre las 4 torres de Set of Fools (N, E, S, O: $pk 0-3 -> cristal dke.sof<k>), asi cada torre invoca un grupo. v300: cada mob de la raid sale de una TORRE (cristal dke.sof al azar, 7-9 bloques hacia el centro). Todo se hace EXPLICITAMENTE en the_end (el tick global corre en el overworld) y sin marcadores intermedios. Si no aparece nada, respaldos: put_f (coordenadas fijas de las 10 torres) y put_p (junto a un jugador de la guarida)
$data modify storage dke:raid j set value {id:"$(id)",v:"$(v)"}
scoreboard players set $ok dke.raid 0
scoreboard players add $pk dke.raid 1
scoreboard players operation $pk dke.raid %= $4 dke.raid
execute store result storage dke:raid j.k int 1 run scoreboard players get $pk dke.raid
execute store result storage dke:raid j.lx int 1 run random value -4..4
execute store result storage dke:raid j.dd int 1 run random value 12..15
# nivel 0 (v304): igual que los ataques de invocacion (pillagers, wither skeletons...): marcador en la torre -> spreadplayers -> `as marcador at @s` -> summon
kill @e[type=minecraft:marker,tag=dke.rp]
function dke:raid/put_m with storage dke:raid j
execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.rp] at @s run spreadplayers ~ ~ 3 7 false @s
$execute in minecraft:the_end as @e[type=minecraft:marker,tag=dke.rp,limit=1] at @s run function dke:raid/sk {id:"$(id)",v:"$(v)"}
kill @e[type=minecraft:marker,tag=dke.rp]
# nivel 1: desplazamiento fijo desde el cristal
execute if score $ok dke.raid matches 0 in minecraft:the_end if entity @e[type=minecraft:end_crystal,tag=dke.sof,limit=1] run function dke:raid/put_t with storage dke:raid j
execute if score $ok dke.raid matches 0 in minecraft:the_end if entity @e[type=minecraft:end_crystal,tag=dke.sof,limit=1] run function dke:raid/put_t2 with storage dke:raid j
execute if score $ok dke.raid matches 0 run function dke:raid/put_fb
execute if score $ok dke.raid matches 0 run function dke:raid/put_f with storage dke:raid j
execute if score $ok dke.raid matches 0 run function dke:raid/put_p with storage dke:raid j
