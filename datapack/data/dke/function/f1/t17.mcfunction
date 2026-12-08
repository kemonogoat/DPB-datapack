# Torre: 5 veces seguidas, marca al jugador mas lejano 2 s (la marca lo sigue) + 1 s fija y sale un sonic boom DESDE EL SUELO en la marca (ciclo de 60 ticks)
execute if score $tt dke.f1 matches 1 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 1..40 run function dke:f1/t17_mark
execute if score $tt dke.f1 matches 41..59 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 60 run function dke:f1/t17_fire
execute if score $tt dke.f1 matches 61 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 61..100 run function dke:f1/t17_mark
execute if score $tt dke.f1 matches 101..119 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 120 run function dke:f1/t17_fire
execute if score $tt dke.f1 matches 121 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 121..160 run function dke:f1/t17_mark
execute if score $tt dke.f1 matches 161..179 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 180 run function dke:f1/t17_fire
execute if score $tt dke.f1 matches 181 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 181..220 run function dke:f1/t17_mark
execute if score $tt dke.f1 matches 221..239 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 240 run function dke:f1/t17_fire
execute if score $tt dke.f1 matches 241 run function dke:f1/t1_init
execute if score $tt dke.f1 matches 241..280 run function dke:f1/t17_mark
execute if score $tt dke.f1 matches 281..299 run function dke:f1/t1_hold
execute if score $tt dke.f1 matches 300 run function dke:f1/t17_fire
execute if score $tt dke.f1 matches 302.. run function dke:f1/tower_end
# DPB mod 1.0.5: anillo color warden en el suelo donde va a salir el sonic boom hacia arriba (marca y espera) / ejecutor: cristal / forzar: /function dke:force/cp/t17
execute at @e[type=minecraft:marker,tag=dke.f1mark,limit=1] positioned over motion_blocking run dpbvfx groundring @e[type=minecraft:marker,tag=dke.f1mark,limit=1] 1fc8c0 2 3
