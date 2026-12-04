# v236: RAID DE 7 OLEADAS en la fase 1 "Set of Fools". Se llama cada tick durante la etapa 1 de p1s. $rd: 0 = sin empezar | 1 = en curso | 2 = superada.
# Los cristales son invulnerables hasta superar TODAS las oleadas; despues hay que destruirlos para que empiece la Chaos Prison.
# Ultimate v175: invulnerables hasta liberar al wither ($cv 1) o ganar la raid / ejecutor: servidor / forzar: automatico
execute unless score $rd dke.raid matches 2 unless score $cv dke.raid matches 1 as @e[type=minecraft:end_crystal,tag=dke.p1c] run data modify entity @s Invulnerable set value 1b
execute if score $rd dke.raid matches 0 run function dke:raid/start
execute if score $rd dke.raid matches 1 run function dke:raid/run
# v333: red de seguridad: con la raid superada nadie debe quedar en aventura por la raid
execute if score $rd dke.raid matches 2 if entity @a[tag=dke.rsv,limit=1] run gamemode survival @a[tag=dke.rsv]
execute if score $rd dke.raid matches 2 run tag @a remove dke.rsv

# Ultimate v155: rayos de aparicion; con la raid superada ($rd 2) los cristales siguen brillando y la barra cuenta los que quedan / ejecutor: servidor / forzar: function dke:raid/tick
# Ultimate v172: particulas del pincho hacia los rayos (so_mv) / ejecutor: servidor / forzar: automatico
execute as @e[type=minecraft:marker,tag=dke.rso] at @s run function dke:raid/so_mv with entity @s data
execute as @e[type=minecraft:marker,tag=dke.rsb] at @s run function dke:raid/sp_tick
execute if score $rd dke.raid matches 2 if score 20tick trueEnding_clock matches 1 as @e[type=minecraft:end_crystal,tag=dke.p1c] run data modify entity @s Glowing set value 1b

# Ultimate v172: warden/wither de las oleadas 5 y 7 (seguimiento, reliquias, sonic boom al 50 %) / ejecutor: servidor / forzar: automatico
function dke:raid/bs_tick
