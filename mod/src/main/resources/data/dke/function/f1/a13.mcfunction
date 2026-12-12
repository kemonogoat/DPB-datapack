# Hiper carga: ghast inmovil (100 HP) 12 s encima del dragon. Si lo destruyen -> se cancela. Si no: 3 laseres TE seguidos + rafaga de wither + escopeta warden, torres cubiertas de obsidiana; luego 10 s de descanso.
execute if score $t dke.f1 matches 1 run function dke:f1/a13_init
execute if score $h dke.f1 matches 1..2 run function dke:f1/a13_tower
execute if score $h dke.f1 matches 1 run function dke:f1/a13_ghast
execute if score $h dke.f1 matches 2 run function dke:f1/a13_laser
