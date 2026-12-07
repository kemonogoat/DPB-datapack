# DPB mod 1.0.2g: todos los beacons llevan la estela de fuego morado del mod (firetrail) / DPB mod 1.0.2h: y en vez del modelo de beacon un pilar de luz de 500 bloques (/dpbvfx pillar, chispas de corte delante) / ejecutor: servidor (compat/phase_tick, cada tick) / forzar: automatico
# DPB mod 1.0.2j: los de la invocacion antes de Prime (dke.sp.bm) tambien son pilares de luz del mod (como Chaos Prison / Final Roar) con su estela de fuego; el pilar lleva la posicion del servidor y se ve aunque el cliente no tenga la entidad
execute as @e[type=minecraft:item_display,tag=dke.sp.bm] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.sp.bm] run dpbvfx pillar @s d45cff
# DPB mod 1.0.2j: y hacen dano como los rayos de Chaos Prison / ejecutor: pilar dke.sp.bm / forzar: invocacion de Prime
execute as @e[type=minecraft:item_display,tag=dke.sp.bm] at @s positioned ~-1 0 ~-1 as @a[dx=3,dy=320,dz=3,gamemode=!spectator,gamemode=!creative] at @s run function dke:tick_entities/hazards/thunder/lightning_damage
execute as @e[type=minecraft:item_display,tag=dke.fdb] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.fdb] run dpbvfx pillar @s d45cff
execute as @e[type=minecraft:item_display,tag=dke.sdv.mv] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.sdv.mv] run dpbvfx pillar @s d45cff
execute as @e[type=minecraft:item_display,tag=dke.vrv.mv] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.vrv.mv] run dpbvfx pillar @s d45cff
execute as @e[type=minecraft:item_display,tag=dke.vrv.bc] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.vrv.bc] run dpbvfx pillar @s d45cff
execute as @e[type=minecraft:item_display,tag=dke.f1bm] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.f1bm] run dpbvfx pillar @s d45cff
