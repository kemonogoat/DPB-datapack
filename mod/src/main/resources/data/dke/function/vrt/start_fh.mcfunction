# DPB mod 1.0.69: ATAQUE FURIOUS VIRTUE-H | Prime (fase 3), FURIOUS | id 22
# DPB mod 1.0.69: ATAQUE que hace: VIRTUE-H con 4 rayos paralelos extra a +-9 y +-18 bloques / ejecutor: dragon / forzar: /dpb attack furious_virtue_h
# FURIOUS VIRTUE-H: VIRTUE-H normal + 4 rayos extra paralelos a +-9 y +-18 bloques (v345). Ejecutor: dragon, en su posicion.
execute if score $act dke.vrt matches 1 run return 0
function dke:vrt/start
execute if score $act dke.vrt matches 1 run scoreboard players set $fv dke.vrt 1
