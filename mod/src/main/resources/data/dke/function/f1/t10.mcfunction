# DPB mod 1.0.69: ATAQUE TOWER LASER (apagado) | Torres (Chaos Prison y Prime) | id t10
# DPB mod 1.0.69: ATAQUE que hace: laser del DKE; desactivado, acaba al momento / ejecutor: cristal torre / forzar: /dpb attack cp/t10
# Laser DKE (cristal 'laser'): carga 60 ticks apuntando al jugador en el suelo y dispara
# v113: DESACTIVADO (rayo + explosion instantanea sin aviso). El ataque termina de inmediato. Reactivar: /scoreboard players set $lsrx dke.compat 1
execute unless score $lsrx dke.compat matches 1 run return run function dke:f1/tower_end
execute if score $tt dke.f1 matches 1 run function dke:crystals/laser/end_crystal_laser_trigger
execute if score $tt dke.f1 matches 1..61 run scoreboard players add @s dke.time 1
execute if score $tt dke.f1 matches 1..61 run function dke:crystals/laser/end_crystal_laser_charging
execute if score $tt dke.f1 matches 62.. run function dke:f1/tower_end
