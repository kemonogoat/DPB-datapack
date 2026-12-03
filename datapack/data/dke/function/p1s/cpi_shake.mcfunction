# Ultimate v191: la estrella, el eco y el ojo tiemblan antes de chocar, cada vez mas fuerte (211-220 suave, 221-226 medio, 227-232 fuerte) / ejecutor: servidor (s3 ticks 211-232) / forzar: automatico
execute if score $p1i dke.p1s matches 211..220 as @e[type=minecraft:item_display,tag=dke.p1orb] run function dke:p1s/shk {a:8}
execute if score $p1i dke.p1s matches 211..220 as @e[type=minecraft:item_display,tag=dke.p1star] run function dke:p1s/shk {a:8}
execute if score $p1i dke.p1s matches 221..226 as @e[type=minecraft:item_display,tag=dke.p1orb] run function dke:p1s/shk {a:18}
execute if score $p1i dke.p1s matches 221..226 as @e[type=minecraft:item_display,tag=dke.p1star] run function dke:p1s/shk {a:18}
execute if score $p1i dke.p1s matches 227.. as @e[type=minecraft:item_display,tag=dke.p1orb] run function dke:p1s/shk {a:32}
execute if score $p1i dke.p1s matches 227.. as @e[type=minecraft:item_display,tag=dke.p1star] run function dke:p1s/shk {a:32}
