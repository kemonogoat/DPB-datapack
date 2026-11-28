# v236: RAID DE 7 OLEADAS en la fase 1 "Set of Fools". Se llama cada tick durante la etapa 1 de p1s. $rd: 0 = sin empezar | 1 = en curso | 2 = superada.
# Los cristales son invulnerables hasta superar TODAS las oleadas; despues hay que destruirlos para que empiece la Chaos Prison.
execute unless score $rd dke.raid matches 2 as @e[type=minecraft:end_crystal,tag=dke.p1c] run data modify entity @s Invulnerable set value 1b
execute if score $rd dke.raid matches 0 run function dke:raid/start
execute if score $rd dke.raid matches 1 run function dke:raid/run
# v333: red de seguridad: con la raid superada nadie debe quedar en aventura por la raid
execute if score $rd dke.raid matches 2 if entity @a[tag=dke.rsv,limit=1] run gamemode survival @a[tag=dke.rsv]
execute if score $rd dke.raid matches 2 run tag @a remove dke.rsv
