# DPB mod 1.0: fin del descanso ($rr) / ejecutor: servidor / forzar: function dke:raid/next
scoreboard players set $rr dke.raid 0
# Empieza la oleada $rw+1 (7). 3 grupos en 3 de los 4 puntos cardinales (el cuarto queda libre, al azar)
scoreboard players add $rw dke.raid 1
# DPB mod 1.0: el jardin se deteriora con cada oleada (grietas, plantas quemadas; lava morada desde la 5) (Java: dpb.island.Garden.damage) / ejecutor: servidor / forzar: /dpbhook island damage <1..7>
execute if score $rw dke.raid matches 2 run dpbhook island damage 1
execute if score $rw dke.raid matches 3 run dpbhook island damage 2
execute if score $rw dke.raid matches 4 run dpbhook island damage 3
execute if score $rw dke.raid matches 5 run dpbhook island damage 4
execute if score $rw dke.raid matches 6 run dpbhook island damage 5
execute if score $rw dke.raid matches 7 run dpbhook island damage 6
scoreboard players set $fbm dke.raid 0
scoreboard players set $pk dke.raid 0
scoreboard players set $4 dke.raid 4
scoreboard players set $rt dke.raid -1
execute store result score $f dke.raid run random value 0..3
scoreboard players set $pa dke.raid 0
scoreboard players set $pb dke.raid 1
scoreboard players set $pc dke.raid 3
execute if score $f dke.raid matches 0 run scoreboard players set $pa dke.raid 1
execute if score $f dke.raid matches ..1 run scoreboard players set $pb dke.raid 2
execute if score $f dke.raid matches 3 run scoreboard players set $pc dke.raid 2
# Ultimate v155: la oleada llena la cola (raid/put) y q_tick saca 1 mob cada 10 ticks / ejecutor: servidor / forzar: function dke:raid/next
data modify storage dke:raid q set value []
execute if score $rw dke.raid matches 1 run function dke:raid/w1
execute if score $rw dke.raid matches 2 run function dke:raid/w2
execute if score $rw dke.raid matches 3 run function dke:raid/w3
execute if score $rw dke.raid matches 4 run function dke:raid/w4
execute if score $rw dke.raid matches 5 run function dke:raid/w5
execute if score $rw dke.raid matches 6 run function dke:raid/w6
execute if score $rw dke.raid matches 7 run function dke:raid/w7
# Ultimate v172: oleada 5 con warden quieto en el pincho; oleada 7 con wither quieto encima del pincho (se liberan al morir el resto, bs_free) / ejecutor: servidor / forzar: function dke:raid/next
# DPB mod 1.0.20: el warden (oleada 5) y el wither (oleada 7) ya no aparecen al empezar: los invoca el cofre de ender cuando sale el ultimo mob de la cola (raid/bs_sum; $rbs 1 warden, 2 wither) / ejecutor: servidor / forzar: function dke:force/wave_skip
scoreboard players set $rbs dke.raid 0
scoreboard players set $rbt dke.raid 0
execute if score $rw dke.raid matches 5 run scoreboard players set $rbs dke.raid 1
execute if score $rw dke.raid matches 7 run scoreboard players set $rbs dke.raid 2
execute store result score $rq dke.raid run data get storage dke:raid q
# Ultimate v173: barra: total = cola + jefe (oleadas 5 y 7); $ra empieza en 0 (antes = total y la barra arrancaba al doble -> a la mitad) / ejecutor: servidor / forzar: function dke:raid/next
scoreboard players operation $rtot dke.raid = $rq dke.raid
execute if entity @e[tag=dke.rboss,limit=1] run scoreboard players add $rtot dke.raid 1
# DPB mod 1.0.20: el jefe que falta por invocar tambien cuenta en la barra / ejecutor: servidor / forzar: function dke:force/wave_skip
execute if score $rbs dke.raid matches 1.. run scoreboard players add $rtot dke.raid 1
# DPB mod 1.0.13: el primer mob espera 12 ticks a que el cofre de ender abra la tapa (Java: dpb.island.RaidChest) / ejecutor: servidor / forzar: /function dke:force/wave_skip
scoreboard players set $rsp dke.raid 12
scoreboard players set $ra dke.raid 0
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:event.raid.horn hostile @s ~ ~ ~ 0.6 1.2
# Ultimate v160: musica de la oleada (music/rm_set: tema 1-3; intro 4-6 + tema 4-5 en la 4; intro 4-6 + finals en la 6) / ejecutor: servidor / forzar: function dke:raid/next
function dke:music/rm_set
