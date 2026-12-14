# DPB mod 1.0.69: ATAQUE HYPERCHARGE (CP) | Chaos Prison (fase 1) | id a13
# DPB mod 1.0.69: ATAQUE que hace: ghast inmovil 12 s sobre el dragon; si no muere, 3 laseres de TRU.E, calaveras y escopeta / ejecutor: dragon / forzar: /dpb attack cp/a13
# Hiper carga: ghast inmovil (100 HP) 12 s encima del dragon. Si lo destruyen -> se cancela. Si no: 3 laseres TE seguidos + rafaga de wither + escopeta warden, torres cubiertas de obsidiana; luego 10 s de descanso.
execute if score $t dke.f1 matches 1 run function dke:f1/a13_init
execute if score $h dke.f1 matches 1..2 run function dke:f1/a13_tower
execute if score $h dke.f1 matches 1 run function dke:f1/a13_ghast
execute if score $h dke.f1 matches 2 run function dke:f1/a13_laser
