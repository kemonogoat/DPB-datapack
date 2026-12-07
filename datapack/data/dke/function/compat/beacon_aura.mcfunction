# DPB mod 1.0.2g: todos los beacons llevan la estela de fuego morado del mod (como el aura del Final Roar): los de la invocacion antes de Prime (dke.sp.bm), FURIOUS DIVE (dke.fdb), SUPER DIVE (dke.sdv.mv), vortice (dke.vrv.mv, dke.vrv.bc) y los de Chaos Prison (dke.f1bm; los rayos dke.hazard.thunder la ponen ellos) / ejecutor: servidor (compat/phase_tick, cada tick) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.sp.bm] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.fdb] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.sdv.mv] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.vrv.mv] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.vrv.bc] run dpbvfx firetrail @s 10 2
execute as @e[type=minecraft:item_display,tag=dke.f1bm] run dpbvfx firetrail @s 10 2
