# Cada tick con la raid en curso. $rt > 0: cuenta atras a la siguiente oleada | $rt = -1: oleada activa
execute store result score $ra dke.raid if entity @e[tag=dke.raider]
function dke:raid/fence
execute if score $rt dke.raid matches 1.. run scoreboard players remove $rt dke.raid 1
# v330: la intro (8 s) empieza 8 s antes de la oleada 4 y de la 6
execute if score $rt dke.raid matches 0 run function dke:raid/next
# Ultimate v155: cola de aparicion (q_tick), descanso de 15 s ($rt 300, raid/cleared) y la oleada solo acaba sin mobs vivos NI en la cola / ejecutor: servidor / forzar: function dke:raid/run
execute if score $rt dke.raid matches -1 if score $rq dke.raid matches 1.. run function dke:raid/q_tick
# DPB mod 1.0.2g: sin cuenta atras en el titulo al acabar el descanso
# Ultimate v172: sin mobs ni cola: se libera el warden/wither quieto; la oleada acaba cuando tambien muere el jefe / ejecutor: servidor / forzar: function dke:raid/run
execute if score $rt dke.raid matches -1 if score $ra dke.raid matches 0 if score $rq dke.raid matches 0 if entity @e[tag=dke.rbf,limit=1] run function dke:raid/bs_free
# DPB mod 1.0.20: invocacion del warden/wither por el cofre cuando ya no queda cola (raid/bs_sum); la oleada no acaba mientras falte por invocar / ejecutor: servidor / forzar: function dke:raid/run
# DPB mod 1.0.34: el jefe sale del orbe (dpb.island.BossOrb) cuando ha muerto toda la oleada, no al vaciarse la cola / ejecutor: servidor / forzar: /dpb skip wave
execute if score $rt dke.raid matches -1 if score $rq dke.raid matches 0 if score $ra dke.raid matches 0 if score $rbs dke.raid matches 1.. run function dke:raid/bs_sum
execute if score $rt dke.raid matches -1 if score $ra dke.raid matches 0 if score $rq dke.raid matches 0 unless score $rbs dke.raid matches 1.. unless entity @e[tag=dke.rboss,limit=1] run function dke:raid/cleared
# v332: reparto de objetivos cada 10 s y 0,5 s despues de salir cada oleada
execute if score $tgc dke.raid matches 1.. run scoreboard players remove $tgc dke.raid 1
execute if score $tgc dke.raid matches 0 if score $rt dke.raid matches -1 run function dke:raid/target
function dke:raid/rules
scoreboard players operation #bv dke.raid = $ra dke.raid
scoreboard players operation #bv dke.raid += $rq dke.raid
# Ultimate v173: el warden/wither cuenta en la barra (el maximo ya no se toca aqui: duplicaba el total y la barra se quedaba a la mitad) / ejecutor: servidor / forzar: automatico
execute store result score #bb dke.raid if entity @e[tag=dke.rboss]
execute if score $rbs dke.raid matches 1.. run scoreboard players add #bb dke.raid 1
scoreboard players operation #bv dke.raid += #bb dke.raid
