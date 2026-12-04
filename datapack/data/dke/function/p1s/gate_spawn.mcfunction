# Ultimate v171: inicio de la pelea: OJO DE ENDER golpeable en el centro (eyeh/make, antes shulker): vale golpe o flecha (vida del shulker invisible dke.gsh, advancement dke:p1s_gate_hit, interaccion en gate_tick) / ejecutor: servidor / forzar: function dke:p1s/gate_start
kill @e[tag=dke.gsh]
execute in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves run function dke:eyeh/make {tg:"dke.gsh",txt:"Golpea o dispara al ojo para comenzar"}
