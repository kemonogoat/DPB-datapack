# macro: id, v, lx, dd, tx, tz. (respaldo 1) punto a dd bloques de la torre (tx,tz) hacia el centro y lx de lado
$execute in minecraft:the_end positioned 0.0 320.0 0.0 facing $(tx) 320 $(tz) positioned ^$(lx) ^ ^$(dd) positioned over motion_blocking_no_leaves run function dke:raid/sk {id:"$(id)",v:"$(v)"}
