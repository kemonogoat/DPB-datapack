# v361: FURIOUS VIRTUE-V: VIRTUE-V normal pero con 3 beacons (el de en medio va al jugador, los otros salen a +-30 grados), que empiezan a moverse 1 s despues de aparecer y van al doble de velocidad. Ejecutor: dragon, en su posicion. Forzar: /function dke:force/furious_virtue_v
execute if score $act dke.vrt matches 1 run return 0
function dke:vrt/start_v
execute if score $act dke.vrt matches 1 run scoreboard players set $fvv dke.vrt 1
