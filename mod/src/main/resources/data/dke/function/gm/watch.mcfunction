# DPB mod 1.0.69: parte de GHASTMINE (Prime)
# cada tick: si un ghast en carga desaparece (muerto) se corta su sonido de carga
execute if score $gc1 dke.gm matches 1 unless entity @e[type=minecraft:ghast,tag=dke.gm,scores={dke.gmi=1},limit=1] run function dke:gm/lost1
execute if score $gc2 dke.gm matches 1 unless entity @e[type=minecraft:ghast,tag=dke.gm,scores={dke.gmi=2},limit=1] run function dke:gm/lost2
execute if score $gc3 dke.gm matches 1 unless entity @e[type=minecraft:ghast,tag=dke.gm,scores={dke.gmi=3},limit=1] run function dke:gm/lost3
