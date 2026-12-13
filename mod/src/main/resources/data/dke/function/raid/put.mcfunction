# Ultimate v155: los mobs de la oleada ya no aparecen de golpe: se anaden a la cola storage dke:raid q (sale 1 cada 10 ticks, raid/q_tick) / ejecutor: servidor (raid/wN) / forzar: function dke:raid/put {id:"minecraft:zombie",v:"plain"}
$data modify storage dke:raid q append value {id:"$(id)",v:"$(v)"}
